% Open geval, effect van de RX-geleider (assumptie 2):
%   kolom links : RX-lus als geleider in NEC (R_RX = 0.05 m, 1 ohm op segment 1) -> rxtx.nec
%   kolom rechts: geen RX-lus in NEC (enkel integratiepad)                        -> tx.nec
%   figuur      : enkel kolom rechts, in 1 rij: geometrie / MATLAB / NEC / MATLAB - NEC
%                 (kolom links enkel in de console-uitvoer)
% Eerst NEC draaien vanuit deze map:
%   nec2++ -i rxtx.nec -o rxtx.out
%   nec2++ -i tx.nec   -o tx.out
% Dan vanuit deze map:  matlab -licmode onlinelicensing -batch "compare_open_rx"
% Andere hoek (decks rxtx40.nec en tx40.nec, zeta = -40 -> psi = +40):
%   matlab -licmode onlinelicensing -batch "zeta_deg = -40; nec_files = {'rxtx40.out', 'tx40.out'}; geo_png = 'nec-geometry-rxtx40-dotted.png'; out_png = 'nec-matlab-open-rx-40.png'; compare_open_rx"
clearvars -except zeta_deg nec_files geo_png out_png; clc; close all;
if ~exist('zeta_deg', 'var')
    zeta_deg = 15; nec_files = {'rxtx.out', 'tx.out'};    % TX tilt om x in NEC; model: RX tilt psi = -zeta
    geo_png = 'nec-geometry-rxtx-dotted.png'; out_png = 'nec-matlab-open-rx.png';   % RX-lus als stippellijn
end

%% ---------------- Parameters (moeten overeenkomen met de NEC-kaarten) ----------------
mu0      = 4*pi*1e-7;
rTX      = 0.15;
rRX      = 0.05;           % RX-lus in rxtx.nec
z_nh     = 0.29;           % NH-vlak 1 cm onder de RX-lus: snijdt de RX-draad niet
nTX      = 250;
d        = 0.30;
c        = [0; 0; d];      % RX centrum = pivot
col_titles = {'RX loop as conductor', 'RX loop omitted'};

%% ---------------- NEC inlezen ----------------
H_nec = cell(1, 2);
for j = 1:2
    [x, y, z, H, I_mag] = parse_and_normalize_nec(nec_files{j});
    xu = unique(x); yu = unique(y); nx = numel(xu); ny = numel(yu);
    assert(numel(x) == nx*ny, 'NEC grid in %s is niet rechthoekig.', nec_files{j});
    assert(all(abs(z - z_nh) < 1e-9), 'NH-vlak in %s ligt niet op z = z_nh.', nec_files{j});
    H_nec{j} = reshape(H, [nx, ny]).';        % NEC laat X het snelst lopen
    fprintf('%s: %dx%d punten, |I_TX| = %.4e A\n', nec_files{j}, nx, ny, I_mag);
    if j == 1, xu1 = xu; yu1 = yu; else, assert(isequal(xu, xu1) && isequal(yu, yu1), 'Grids verschillen.'); end
end
[X, Y] = meshgrid(xu, yu); Z = z_nh * ones(size(X));

%% ---------------- MATLAB Biot-Savart (zoals compare_open.m) ----------------
% Model: TX vlak in de oorsprong, RX gekanteld met R = Rx(-zeta) om c.
% NEC-punt p' hoort bij p = c + R (p' - c).
Rx = @(a) [1 0 0; 0 cos(a) -sin(a); 0 sin(a) cos(a)];
R  = Rx(deg2rad(-zeta_deg));
P  = c + R * ([X(:) Y(:) Z(:)].' - c);

t_tx  = linspace(0, 2*pi, nTX + 1); t_tx(end) = [];
r_tx  = [rTX*cos(t_tx); rTX*sin(t_tx); zeros(1, nTX)];
dl_tx = [-rTX*sin(t_tx); rTX*cos(t_tx); zeros(1, nTX)] * (2*pi/nTX);
B = zeros(size(P));
for k = 1:nTX
    Rm = P - r_tx(:, k);
    B  = B + (mu0/(4*pi)) * cross(repmat(dl_tx(:, k), 1, size(P, 2)), Rm, 1) ./ vecnorm(Rm).^3;
end
H_mat = reshape(vecnorm(B) / mu0 * 1000, size(X));   % [(mA/m)/A]

%% ---------------- Delta ----------------
dH = cellfun(@(h) H_mat - h, H_nec, 'UniformOutput', false);
fprintf('\n================ VERGELIJKING ================\n');
for j = 1:2
    rel = abs(dH{j}) ./ H_nec{j} * 100;
    fprintf('%-22s: Delta %.3f .. %.3f mA/m, |rel| max %.3f %%, gem. %.3f %%\n', ...
        col_titles{j}, min(dH{j}(:)), max(dH{j}(:)), max(rel(:)), mean(rel(:), 'omitnan'));
end
inside = hypot(X, Y) < rRX;
fprintf('Onder RX-lus, gem. H_NEC/H_MATLAB: met RX %.4f, zonder RX %.4f\n', ...
    mean(H_nec{1}(inside) ./ H_mat(inside)), mean(H_nec{2}(inside) ./ H_mat(inside)));
fprintf('==============================================\n');

%% ---------------- Figuur (thesis) ----------------
% Enkel het geval zonder RX-lus, in 1 rij: geometrie / MATLAB / NEC / verschil. Assen manueel in cm.
% De geometrie is de screenshot met beide lussen, de RX-lus als stippellijn (enkel integratiepad).
H_open = H_nec{2}; dH_open = dH{2};
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 18.8 5.4]);
if exist('theme', 'file'), theme(fig, 'light'); end
s = 3.4; b = 1.1;                                          % asgrootte en onderrand [cm]
pos   = {[0 b 3.6 s], [4.6 b s s], [8.2 b s s], [13.6 b s s]};   % (a) geometrie, (b), (c), (d)
cbpos = {[11.75 b 0.25 s], [17.15 b 0.25 s]};             % kleurbalken naast (c) en (d)
clim_H = [min([H_mat(:); H_open(:)]), max([H_mat(:); H_open(:)])];

ax = gobjects(1, 4);
ax(1) = axes(fig, 'Units', 'centimeters');
image(ax(1), imread(geo_png));
axis(ax(1), 'image', 'off');
title(ax(1), '(a) Geometry', 'FontWeight', 'normal', 'Color', 'k', 'Visible', 'on');
data  = {H_mat, H_open, dH_open};
names = {'(b) MATLAB', '(c) NEC-2', '(d) MATLAB - NEC-2'};
for i = 2:4
    ax(i) = axes(fig, 'Units', 'centimeters');
    imagesc(ax(i), xu, yu, data{i-1});
    set(ax(i), 'YDir', 'normal', 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'Box', 'on', ...
        'XTick', -0.1:0.1:0.1, 'YTick', -0.2:0.1:0.2, 'XTickLabelRotation', 0, 'DataAspectRatio', [1 1 1]);
    title(ax(i), names{i-1}, 'FontWeight', 'normal', 'Color', 'k');
    xlabel(ax(i), 'x_{RX} [m]');
    if i == 2, ylabel(ax(i), 'y_{RX} [m]'); else, set(ax(i), 'YTickLabel', []); end
end
colormap(ax(2), parula); colormap(ax(3), parula); clim(ax(2), clim_H); clim(ax(3), clim_H);
colormap(ax(4), bwr(256)); clim(ax(4), [-1 1] * max(abs(dH_open(:))));   % symmetrisch rond 0
cb  = colorbar(ax(3), 'Color', 'k'); cb.Label.String  = 'H_{tot} [(mA/m)/A]';         % gedeeld door (b) en (c)
cb4 = colorbar(ax(4), 'Color', 'k'); cb4.Label.String = '\DeltaH_{tot} [(mA/m)/A]';
fontsize(fig, 9, 'points');
for i = 1:4, ax(i).Position = pos{i}; end                 % na colorbar(): die verkleint de assen
cb.Units  = 'centimeters'; cb.Position  = cbpos{1};
cb4.Units = 'centimeters'; cb4.Position = cbpos{2};

exportgraphics(fig, out_png, 'Resolution', 600, 'BackgroundColor', 'white');
fprintf('Opgeslagen: %s\n', out_png);

%% ======================= Helpers =======================
function cmap = bwr(n)
    % Blauw-wit-rood divergerende kleurenschaal, wit in het midden (zoals compare_open.m).
    t = linspace(-1, 1, n).';
    blue = [0.23 0.30 0.75]; red = [0.71 0.02 0.15];
    cmap = (t < 0) .* ((1 + t) .* [1 1 1] - t .* blue) + (t >= 0) .* ((1 - t) .* [1 1 1] + t .* red);
end

% Kopie van de parser in compare_open.m (NEAR MAGNETIC FIELDS, genormaliseerd op |I_TX|).
function [x, y, z, H_tot, I_mag] = parse_and_normalize_nec(output_file)
    fid = fopen(output_file, 'r');
    if fid == -1, error('Kan %s niet openen. Draai eerst NEC (zie bovenaan dit script).', output_file); end
    I_real = []; I_imag = [];
    x = []; y = []; z = []; H_tot = [];
    in_antenna_input = false; in_near_field = false;
    while ~feof(fid)
        line = fgetl(fid);
        if ~ischar(line), break; end
        if contains(line, 'ANTENNA INPUT PARAMETERS'), in_antenna_input = true; continue; end
        if in_antenna_input
            dd = sscanf(line, '%f');
            if length(dd) >= 6 && isempty(I_real)
                I_real = dd(5); I_imag = dd(6); in_antenna_input = false;
            end
        end
        if contains(line, 'NEAR MAGNETIC FIELD') || contains(line, 'NEAR FIELD')
            in_near_field = true; continue;
        end
        if in_near_field
            if contains(line, 'RADIATION PATTERN') || contains(line, 'TIMING') || contains(line, 'NEXT DATA CARD')
                break;
            end
            dd = sscanf(line, '%f');
            if length(dd) >= 10
                x(end+1) = dd(1); y(end+1) = dd(2); z(end+1) = dd(3); %#ok<*AGROW>
                H_tot(end+1) = dd(10) * 1000;
            elseif length(dd) == 9
                x(end+1) = dd(1); y(end+1) = dd(2); z(end+1) = dd(3);
                H_tot(end+1) = sqrt(dd(4)^2 + dd(6)^2 + dd(8)^2) * 1000;
            end
        end
    end
    fclose(fid);
    if isempty(I_real), error('Geen antennestroom gevonden in %s.', output_file); end
    I_mag = hypot(I_real, I_imag);
    H_tot = H_tot / I_mag;
end
