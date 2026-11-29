% Open geval, laterale verschuiving zonder kanteling, effect van de RX-geleider (assumptie 2):
%   kolom links : RX-lus als geleider in NEC (R_RX = 0.05 m, 1 ohm op segment 1) -> rxtx_lat.nec
%   kolom rechts: geen RX-lus in NEC (enkel integratiepad)                        -> tx_lat.nec
%   rijen       : geometrie / MATLAB / NEC / MATLAB - NEC
% Zelfde opbouw als compare_open_rx.m, maar R = I en het RX-centrum ligt op (x0, 0, d) t.o.v. de TX.
% Eerst NEC draaien vanuit matlab/nec:
%   nec2++ -i models/rxtx_lat.nec -o out/rxtx_lat.out
%   nec2++ -i models/tx_lat.nec   -o out/tx_lat.out
% Dan vanuit matlab/:  matlab -licmode onlinelicensing -batch "compare_open_lat"
clear; clc; close all;

%% ---------------- Parameters (moeten overeenkomen met de NEC-kaarten) ----------------
mu0      = 4*pi*1e-7;
rTX      = 0.15;
rRX      = 0.05;           % RX-lus in rxtx_lat.nec
z_nh     = 0.29;           % NH-vlak 1 cm onder de RX-lus: snijdt de RX-draad niet
nTX      = 250;
d        = 0.30;
x0       = 0.10;           % RX-centrum t.o.v. TX; in NEC staat de TX op (-x0, 0, 0)
nec_files = {fullfile('nec', 'out', 'rxtx_lat.out'), fullfile('nec', 'out', 'tx_lat.out')};
col_titles = {'RX loop as conductor', 'RX loop omitted'};
% 4nec2-screenshots zoals in compare_open_rx.m; ontbreken ze, dan wordt de geometrie getekend.
geo_png   = fullfile('..', 'thesis', 'images', {'nec-geometry-rxtx-lat.png', 'nec-geometry-tx-lat.png'});
out_png   = fullfile('..', 'thesis', 'images', 'nec-matlab-open-lat.png');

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

%% ---------------- MATLAB Biot-Savart (zoals compare_open_rx.m) ----------------
% Model: TX vlak in de oorsprong, RX-centrum in c = (x0, 0, d). NEC-punt p' hoort bij p = p' + (x0, 0, 0).
P = [X(:).' + x0; Y(:).'; Z(:).'];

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
% 2 kolommen x 4 rijen, assen manueel in cm (zoals compare_open_rx.m).
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 16 20.6]);
if exist('theme', 'file'), theme(fig, 'light'); end
s  = 4.4;  gx = [1.4 6.2];                       % asgrootte, x-positie kolommen [cm]
gy = [16.5 11.5 6.3 1.1];                        % y-positie rijen [cm] (geometrie bovenaan)
clim_H = [min(H_mat(:)), max(H_mat(:))];   % schaal van het model; NEC satureert vlak bij de RX-draad
dmax   = max(abs([dH{1}(:); dH{2}(:)]));       % gedeelde, symmetrische schaal voor beide kolommen
labels = 'abcdefgh';
tt = linspace(0, 2*pi, 181);

ax = gobjects(4, 2);
for j = 1:2
    % rij 1: geometrie (NEC-frame)
    ax(1, j) = axes(fig, 'Units', 'centimeters');
    if isfile(geo_png{j})
        image(ax(1, j), imread(geo_png{j}));
        axis(ax(1, j), 'image', 'off');
    else
        hold(ax(1, j), 'on');
        plot3(ax(1, j), -x0 + rTX*cos(tt), rTX*sin(tt), 0*tt, 'b', 'LineWidth', 1.2);           % TX
        rx_style = {'r-', 'r:'};
        plot3(ax(1, j), rRX*cos(tt), rRX*sin(tt), d + 0*tt, rx_style{j}, 'LineWidth', 1.2);   % RX
        plot3(ax(1, j), [xu(1) xu(end) xu(end) xu(1) xu(1)], [yu(1) yu(1) yu(end) yu(end) yu(1)], ...
            z_nh*ones(1, 5), 'Color', [0.5 0.5 0.5]);                                         % NH-vlak
        view(ax(1, j), 30, 20); axis(ax(1, j), 'equal', 'off');
    end
    title(ax(1, j), sprintf('(%s) %s', labels(j), col_titles{j}), 'FontWeight', 'normal', 'Color', 'k', 'Visible', 'on');

    % rijen 2-4: kaarten in het RX-vlak
    data = {H_mat, H_nec{j}, dH{j}};
    names = {'MATLAB', 'NEC-2', 'MATLAB - NEC-2'};
    for i = 2:4
        ax(i, j) = axes(fig, 'Units', 'centimeters');
        imagesc(ax(i, j), xu, yu, data{i-1}, 'AlphaData', ~isnan(data{i-1}));
        set(ax(i, j), 'YDir', 'normal', 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'Box', 'on', ...
            'XTick', -0.1:0.1:0.1, 'YTick', -0.2:0.1:0.2, 'XTickLabelRotation', 0, 'DataAspectRatio', [1 1 1]);
        title(ax(i, j), sprintf('(%s) %s', labels(2*(i-1) + j), names{i-1}), 'FontWeight', 'normal', 'Color', 'k');
        if i < 4, set(ax(i, j), 'XTickLabel', []); else, xlabel(ax(i, j), 'x_{RX} [m]'); end
        if j == 2, set(ax(i, j), 'YTickLabel', []); else, ylabel(ax(i, j), 'y_{RX} [m]'); end
        if i < 4
            colormap(ax(i, j), parula); clim(ax(i, j), clim_H);
        else
            colormap(ax(i, j), bwr(256)); clim(ax(i, j), [-1 1] * dmax);
        end
    end
end
cb  = colorbar(ax(2, 2), 'Color', 'k'); cb.Label.String  = 'H_{tot} [(mA/m)/A]';          % rijen 2-3
cb4 = colorbar(ax(4, 2), 'Color', 'k'); cb4.Label.String = '\DeltaH_{tot} [(mA/m)/A]';    % rij 4
fontsize(fig, 9, 'points');
for i = 1:4, for j = 1:2, ax(i, j).Position = [gx(j) gy(i) s s - (i == 1)*1.0]; end, end
cb.Units  = 'centimeters'; cb.Position  = [gx(2) + s + 0.3, gy(3), 0.25, gy(2) + s - gy(3)];
cb4.Units = 'centimeters'; cb4.Position = [gx(2) + s + 0.3, gy(4), 0.25, s];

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
