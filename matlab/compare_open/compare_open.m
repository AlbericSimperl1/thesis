% Open geval: NEC vs MATLAB Biot-Savart (open_angles) op exact dezelfde punten.
% Run vanuit deze map:  matlab -licmode onlinelicensing -batch "compare_open"
% Andere hoek (deck tx40.nec, zeta = -40 -> psi = +40):
%   matlab -licmode onlinelicensing -batch "phi_deg = -40; nec_file = 'tx40.out'; out_png = 'nec-matlab-open-40.png'; compare_open"
clearvars -except phi_deg nec_file out_png; clc; close all;
if ~exist('phi_deg', 'var'), phi_deg = 15; nec_file = 'tx.out'; out_png = 'nec-matlab-open.png'; end

%% ---------------- Parameters (moeten overeenkomen met het NEC-model) ----------------
mu0      = 4*pi*1e-7;
I_tx     = 1.0;            % MATLAB stroom [A]; NEC wordt op |I| genormaliseerd
rTX      = 0.15;
nTX      = 250;
c        = [0; 0; 0.30];   % RX centrum = pivot
theta_deg = 0;             % RX tilt om y
nec_label = 'NEC-2, 10 MHz';                                 % frequentie van nec_file

%% ---------------- NEC inlezen ----------------
[x, y, z, H_nec, I_mag] = parse_and_normalize_nec(nec_file);
xu = unique(x); yu = unique(y);
nx = numel(xu); ny = numel(yu);
assert(numel(x) == nx*ny, 'NEC grid is niet rechthoekig (%d punten, %dx%d).', numel(x), nx, ny);
% NEC laat X het snelst lopen -> reshape naar (nx,ny) en transponeren naar (ny,nx)
X = reshape(x, [nx, ny]).'; Y = reshape(y, [nx, ny]).'; Z = reshape(z, [nx, ny]).';
H_nec = reshape(H_nec, [nx, ny]).';
assert(isequal(X(1,:), xu(:).') && isequal(Y(:,1), yu(:)), 'Onverwachte puntvolgorde in NEC output.');
fprintf('NEC: %dx%d punten, x in [%.3f, %.3f], y in [%.3f, %.3f], z = %.4f m, |I| = %.4e A\n', ...
    nx, ny, xu(1), xu(end), yu(1), yu(end), Z(1), I_mag);

%% ---------------- MATLAB Biot-Savart (zoals open_angles.m) ----------------
% NEC rekent in het RX-frame (RX vlak, TX gekanteld = system-swap).
% open_angles rekent in het TX-frame (TX vlak, RX gekanteld met R).
% Zelfde fysisch punt: p_global = c + R * (p_nec - c).
phi = deg2rad(-phi_deg); theta = deg2rad(-theta_deg);
Rx = [1 0 0; 0 cos(phi) -sin(phi); 0 sin(phi) cos(phi)];
Ry = [cos(theta) 0 sin(theta); 0 1 0; -sin(theta) 0 cos(theta)];
R  = Rx * Ry;                                    % inverse van GM (NEC draait eerst om X, dan om Y)

P = c + R * ([X(:) Y(:) Z(:)].' - c);           % [3 x Npts] globale punten

t_tx  = linspace(0, 2*pi, nTX + 1); t_tx(end) = [];
dt_tx = 2*pi / nTX;
r_tx  = [rTX*cos(t_tx); rTX*sin(t_tx); zeros(1, nTX)];
dl_tx = [-rTX*sin(t_tx)*dt_tx; rTX*cos(t_tx)*dt_tx; zeros(1, nTX)];

B = zeros(size(P));
for k = 1:nTX                                    % lus over segmenten: geheugen O(Npts)
    Rm   = P - r_tx(:, k);
    dist = sqrt(sum(Rm.^2, 1));
    B    = B + (mu0*I_tx/(4*pi)) * cross(repmat(dl_tx(:, k), 1, size(P, 2)), Rm, 1) ./ dist.^3;
end
H_mat = reshape(sqrt(sum(B.^2, 1)) / mu0 * 1000, [ny, nx]);   % [mA/m] (|H| is rotatie-invariant)

%% ---------------- Delta ----------------
dH     = H_mat - H_nec;
relErr = abs(dH) ./ H_nec * 100;
fprintf('\n================ VERGELIJKING ================\n');
fprintf('H_tot NEC    : %.2f .. %.2f mA/m (per A)\n', min(H_nec(:)), max(H_nec(:)));
fprintf('H_tot MATLAB : %.2f .. %.2f mA/m\n', min(H_mat(:)), max(H_mat(:)));
fprintf('Delta        : %.3f .. %.3f mA/m\n', min(dH(:)), max(dH(:)));
fprintf('|rel. fout|  : max %.3f %%, gemiddeld %.3f %%\n', max(relErr(:)), mean(relErr(:)));
fprintf('==============================================\n');

%% ---------------- Figuur (thesis) ----------------
% Assen manueel in cm geplaatst: tiledlayout + axis equal laat grote gaten en overlap.
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 16 5.6]);
if exist('theme', 'file'), theme(fig, 'light'); end   % nieuwe MATLAB: niet het donkere desktopthema erven
clim_H = [min([H_nec(:); H_mat(:)]), max([H_nec(:); H_mat(:)])];
s = 3.6; b = 1.1;                                  % asgrootte en onderrand [cm]
pos = {[1.3 b s s], [5.2 b s s], [10.6 b s s]};    % (a), (b), (c)
cbpos = {[9.0 b 0.25 s], [14.4 b 0.25 s]};         % kleurbalken naast (b) en (c)
data   = {H_mat, H_nec, dH};
titles = {'(a) MATLAB', '(b) NEC-2', '(c) (a) - (b)'};
ax = gobjects(1, 3);
for i = 1:3
    ax(i) = axes(fig, 'Units', 'centimeters');
    imagesc(ax(i), xu, yu, data{i});
    set(ax(i), 'YDir', 'normal', 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'Box', 'on', ...
        'XTick', -0.1:0.1:0.1, 'YTick', -0.2:0.1:0.2, 'XTickLabelRotation', 0, ...
        'DataAspectRatio', [1 1 1]);           % x-ticks zonder +-0.2: die botsen tussen (a) en (b)
    title(ax(i), titles{i}, 'FontWeight', 'normal', 'Color', 'k');
    xlabel(ax(i), 'x_{RX} [m]');
end
ylabel(ax(1), 'y_{RX} [m]');
set(ax(2:3), 'YTickLabel', []);                    % zelfde y-as als (a)
colormap(ax(1), parula); colormap(ax(2), parula); clim(ax(1), clim_H); clim(ax(2), clim_H);
colormap(ax(3), bwr(256)); clim(ax(3), [-1 1] * max(abs(dH(:))));   % symmetrisch rond 0
cb  = colorbar(ax(2), 'Color', 'k'); cb.Label.String  = 'H_{tot} [(mA/m)/A]';   % gedeeld door (a) en (b)
cb3 = colorbar(ax(3), 'Color', 'k'); cb3.Label.String = '\DeltaH_{tot} [(mA/m)/A]';
fontsize(fig, 9, 'points');
for i = 1:3, ax(i).Position = pos{i}; end          % na colorbar(): die verkleint de assen
cb.Units = 'centimeters'; cb.Position = cbpos{1};
cb3.Units = 'centimeters'; cb3.Position = cbpos{2};

exportgraphics(fig, out_png, 'Resolution', 600, 'BackgroundColor', 'white');
fprintf('Opgeslagen: %s\n', out_png);

%% ======================= Helpers =======================
function cmap = bwr(n)
    % Blauw-wit-rood divergerende kleurenschaal, wit in het midden.
    t = linspace(-1, 1, n).';
    blue = [0.23 0.30 0.75]; red = [0.71 0.02 0.15];
    cmap = (t < 0) .* ((1 + t) .* [1 1 1] - t .* blue) + (t >= 0) .* ((1 - t) .* [1 1 1] + t .* red);
end

% Zelfde parser als gebruikdeze.m, maar geeft ook z terug en enkel H_tot.
function [x, y, z, H_tot, I_mag] = parse_and_normalize_nec(output_file)
    fid = fopen(output_file, 'r');
    if fid == -1, error('Kan het bestand %s niet openen.', output_file); end

    I_real = []; I_imag = [];
    x = []; y = []; z = []; H_tot = [];
    in_antenna_input = false; in_near_field = false;

    while ~feof(fid)
        line = fgetl(fid);
        if ~ischar(line), break; end

        if contains(line, 'ANTENNA INPUT PARAMETERS'), in_antenna_input = true; continue; end
        if in_antenna_input
            d = sscanf(line, '%f');
            if length(d) >= 6 && isempty(I_real)
                I_real = d(5); I_imag = d(6); in_antenna_input = false;
            end
        end

        if contains(line, 'NEAR MAGNETIC FIELD') || contains(line, 'NEAR FIELD')
            in_near_field = true; continue;
        end
        if in_near_field
            if contains(line, 'RADIATION PATTERN') || contains(line, 'TIMING') || contains(line, 'NEXT DATA CARD')
                break;
            end
            d = sscanf(line, '%f');
            if length(d) >= 10
                x(end+1) = d(1); y(end+1) = d(2); z(end+1) = d(3); %#ok<*AGROW>
                H_tot(end+1) = d(10) * 1000;                        % [mA/m]
            elseif length(d) == 9                                    % mag/fase, geen totaalkolom
                x(end+1) = d(1); y(end+1) = d(2); z(end+1) = d(3);
                H_tot(end+1) = sqrt(d(4)^2 + d(6)^2 + d(8)^2) * 1000;
            end
        end
    end
    fclose(fid);

    if isempty(I_real)
        warning('Geen antennestroom gevonden in %s (I_mag = 1).', output_file);
        I_mag = 1;
    else
        I_mag = hypot(I_real, I_imag);
    end
    H_tot = H_tot / I_mag;
end
