% Flux door een vlakke RX-lus in (0, 0, d) voor een gekantelde TX-lus in de oorsprong:
%   gamma om y, zeta om x (Q_TX = R_y(gamma) R_x(zeta), zoals NEC-GM); twee gevallen in 'cases'.
%   RX-lus weggelaten in NEC (enkel integratiepad), NH-raster op z = d, celgecentreerd.
% Eerst NEC draaien vanuit matlab/nec:
%   nec2++ -i models/tx_rot_g<gamma>_z<zeta>.nec -o out/tx_rot_g<gamma>_z<zeta>.out
% Dan vanuit matlab/:  matlab -licmode onlinelicensing -batch "flux_tx_rot"
clear; clc; close all;

mu0 = 4*pi*1e-7; rTX = 0.15; rRX = 0.05; d = 0.30; nTX = 360;
cases = [45 45; 45 20];                    % [gamma zeta] in graden, per rij een geval
name = @(j) sprintf('g%d_z%d', cases(j, 1), cases(j, 2));
out_png = sprintf('flux_tx_rot_%s_%s.png', name(1), name(2));

Ry = @(a) [cos(a) 0 sin(a); 0 1 0; -sin(a) 0 cos(a)];
Rx = @(a) [1 0 0; 0 cos(a) -sin(a); 0 sin(a) cos(a)];
H = cell(1, 2); Phi = zeros(1, 2);
for j = 1:2
    [x, y, z, Hz] = read_nh(fullfile('nec', 'out', ['tx_rot_' name(j) '.out']));
    assert(all(abs(z - d) < 1e-9), 'NH-vlak ligt niet op z = d.');
    xu = unique(x); yu = unique(y); dA = (xu(2) - xu(1)) * (yu(2) - yu(1));
    in = hypot(x, y) < rRX;
    Phi(j) = mu0 * sum(Hz(in)) * dA;                   % [Wb/A], celgecentreerd raster
    % Hz is (op de fase na) reeel; teken zo gekozen dat de flux positief is. NEC laat X het snelst lopen.
    H{j} = reshape(real(Hz) * sign(real(Phi(j))), numel(xu), numel(yu)).' * 1000;   % [(mA/m)/A]

    % Controle: Biot-Savart (quasi-statisch) op dezelfde punten
    Q = Ry(deg2rad(cases(j, 1))) * Rx(deg2rad(cases(j, 2)));
    t = (0:nTX-1) * 2*pi/nTX;
    r_tx = Q * [rTX*cos(t); rTX*sin(t); zeros(1, nTX)];
    dl   = Q * [-rTX*sin(t); rTX*cos(t); zeros(1, nTX)] * (2*pi/nTX);
    P = [x(in); y(in); z(in)]; Bz = zeros(1, size(P, 2));
    for k = 1:nTX
        Rm = P - r_tx(:, k);
        Bz = Bz + (mu0/(4*pi)) * (dl(1, k)*Rm(2, :) - dl(2, k)*Rm(1, :)) ./ vecnorm(Rm).^3;
    end
    Phi_bs = sum(Bz) * dA;
    fprintf('gamma = %2d, zeta = %2d deg (alpha = %.1f): |Phi_NEC| = %.4f nWb/A, |Phi_BS| = %.4f nWb/A, verschil %.3f %%\n', ...
        cases(j, :), acosd(prod(cosd(cases(j, :)))), abs(Phi(j))*1e9, abs(Phi_bs)*1e9, (abs(Phi(j))/abs(Phi_bs) - 1)*100);
end

%% ---------------- Figuur ----------------
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 16 7.5]);
if exist('theme', 'file'), theme(fig, 'light'); end
tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
clim_H = [min([H{1}(:); H{2}(:)]), max([H{1}(:); H{2}(:)])];
tc = linspace(0, 2*pi, 200);
for j = 1:2
    ax = nexttile(tl);
    imagesc(ax, xu, yu, H{j}); hold(ax, 'on');
    plot(ax, rRX*cos(tc), rRX*sin(tc), 'w--', 'LineWidth', 1);
    set(ax, 'YDir', 'normal', 'DataAspectRatio', [1 1 1], 'Box', 'on');
    clim(ax, clim_H); colormap(ax, parula);
    title(ax, sprintf('\\gamma = %d°, \\zeta = %d°', cases(j, :)), 'FontWeight', 'normal');
    text(ax, 0, -0.085, sprintf('|\\Phi| = %.3f nWb/A', abs(Phi(j))*1e9), ...
        'Color', 'w', 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    xlabel(ax, 'x [m]'); if j == 1, ylabel(ax, 'y [m]'); end
end
cb = colorbar(ax); cb.Layout.Tile = 'east'; cb.Label.String = 'H_z [(mA/m)/A]';
fontsize(fig, 9, 'points'); fig.Position(3:4) = [16 7.5];   % batch-modus negeert soms de figuurgrootte
exportgraphics(fig, out_png, 'Resolution', 300, 'BackgroundColor', 'white');
fprintf('Opgeslagen: %s\n', out_png);

%% ======================= Helper =======================
% NEAR MAGNETIC FIELDS uit een NEC-2 .out, complexe Hz en |H| genormaliseerd op de TX-stroom.
function [x, y, z, Hz] = read_nh(f)
    txt = splitlines(fileread(f));
    ia = find(contains(txt, 'ANTENNA INPUT PARAMETERS'), 1);
    assert(~isempty(ia), 'Geen antennestroom in %s. Draai eerst NEC.', f);
    v = sscanf(txt{ia + 3}, '%f');
    I = complex(v(5), v(6));
    in = find(contains(txt, 'NEAR MAGNETIC FIELDS'), 1);
    D = zeros(0, 9);
    for k = in+4:numel(txt)
        v = sscanf(txt{k}, '%f');
        if numel(v) ~= 9, break; end
        D(end+1, :) = v.'; %#ok<AGROW>
    end
    x = D(:, 1).'; y = D(:, 2).'; z = D(:, 3).';
    Hc = D(:, [4 6 8]) .* exp(1j * deg2rad(D(:, [5 7 9]))) / I;
    Hz = Hc(:, 3).'; Habs = vecnorm(Hc, 2, 2).';
end
