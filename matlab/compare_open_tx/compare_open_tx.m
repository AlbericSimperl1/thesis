% Open geval, TX-rotatie: TX in de oorsprong gekanteld over zeta om x (gamma = 0), RX vlak in (0, 0, d).
%   Geen system-swap: NEC en model gebruiken hetzelfde frame (GM: ROX = zeta, ROY = gamma).
%   RX-lus weggelaten in NEC (enkel integratiepad), NH-raster celgecentreerd op z = d.
% Eerst NEC draaien vanuit deze map:
%   LD_LIBRARY_PATH=/usr/local/lib nec2++ -i tx_rot_z40.nec -o tx_rot_z40.out
% Dan vanuit deze map:  matlab -licmode onlinelicensing -batch "compare_open_tx"
clear; clc; close all;

mu0 = 4*pi*1e-7; rTX = 0.15; rRX = 0.05; d = 0.30; nTX = 250;
gamma = 0; zeta = 40;                                  % [deg], moet overeenkomen met de GM-kaart
nec_file = 'tx_rot_z40.out'; out_png = 'nec-matlab-open-tx.png';

%% ---------------- NEC inlezen ----------------
[x, y, z, Hc] = read_nh(nec_file);                     % Hc: [N x 3] complex, per A TX-stroom
assert(all(abs(z - d) < 1e-9), 'NH-vlak ligt niet op z = d.');
xu = unique(x); yu = unique(y); nx = numel(xu); ny = numel(yu);
assert(numel(x) == nx*ny, 'NEC grid is niet rechthoekig.');
dA = (xu(2) - xu(1)) * (yu(2) - yu(1));

%% ---------------- MATLAB Biot-Savart, gekantelde TX ----------------
Ry = @(a) [cos(a) 0 sin(a); 0 1 0; -sin(a) 0 cos(a)];
Rx = @(a) [1 0 0; 0 cos(a) -sin(a); 0 sin(a) cos(a)];
Q  = Ry(deg2rad(gamma)) * Rx(deg2rad(zeta));
t  = (0:nTX-1) * 2*pi/nTX;
r_tx = Q * [rTX*cos(t); rTX*sin(t); zeros(1, nTX)];
dl   = Q * [-rTX*sin(t); rTX*cos(t); zeros(1, nTX)] * (2*pi/nTX);
P = [x; y; z]; B = zeros(size(P));
for k = 1:nTX
    Rm = P - r_tx(:, k);
    B  = B + (mu0/(4*pi)) * cross(repmat(dl(:, k), 1, size(P, 2)), Rm, 1) ./ vecnorm(Rm).^3;
end
H_bs = B / mu0;                                        % [3 x N], (A/m)/A

%% ---------------- Vergelijking ----------------
% Na deling door I is Hc (op 10 MHz) reeel; teken zo gekozen dat Hz overeenkomt met BS.
Hn = real(Hc.'); in = hypot(x, y) < rRX;
s  = sign(sum(Hn(3, in)) * sum(H_bs(3, in)));  Hn = s * Hn;
fprintf('Fase-check: max |Im(Hc)| / max |Hc| = %.2e\n', max(abs(imag(Hc(:)))) / max(abs(Hc(:))));

H_nec = reshape(vecnorm(Hn) * 1000, nx, ny).';        % [(mA/m)/A], NEC laat X het snelst lopen
H_mat = reshape(vecnorm(H_bs) * 1000, nx, ny).';
dH = H_mat - H_nec; rel = abs(dH) ./ H_nec * 100;
Phi_nec = mu0 * sum(Hn(3, in)) * dA; Phi_bs = mu0 * sum(H_bs(3, in)) * dA;
fprintf('\n====== TX-rotatie gamma = %d, zeta = %d deg ======\n', gamma, zeta);
fprintf('|H| NEC    : %.3f .. %.3f (mA/m)/A\n', min(H_nec(:)), max(H_nec(:)));
fprintf('|H| MATLAB : %.3f .. %.3f (mA/m)/A\n', min(H_mat(:)), max(H_mat(:)));
fprintf('|rel. fout|: max %.3f %%, gemiddeld %.3f %%\n', max(rel(:)), mean(rel(:)));
fprintf('Componenten: max |H_BS - H_NEC| / max |H| = %.3f %%\n', max(vecnorm(H_bs - Hn)) / max(vecnorm(H_bs)) * 100);
fprintf('Flux RX (r < %.2f m): NEC %.4f nWb/A, BS %.4f nWb/A, verschil %.3f %%\n', ...
    rRX, Phi_nec*1e9, Phi_bs*1e9, (Phi_nec/Phi_bs - 1)*100);

%% ---------------- Figuur (zelfde opbouw als compare_open.m) ----------------
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 16 5.6]);
if exist('theme', 'file'), theme(fig, 'light'); end
clim_H = [min([H_nec(:); H_mat(:)]), max([H_nec(:); H_mat(:)])];
sz = 3.6; b = 1.1;
pos = {[1.3 b sz sz], [5.2 b sz sz], [10.6 b sz sz]}; cbpos = {[9.0 b 0.25 sz], [14.4 b 0.25 sz]};
data = {H_nec, H_mat, dH}; titles = {'(a) NEC-2', '(b) Biot-Savart', '(c) (b) - (a)'};
tc = linspace(0, 2*pi, 200); ax = gobjects(1, 3);
for i = 1:3
    ax(i) = axes(fig, 'Units', 'centimeters');
    imagesc(ax(i), xu, yu, data{i}); hold(ax(i), 'on');
    plot(ax(i), rRX*cos(tc), rRX*sin(tc), 'k:', 'LineWidth', 0.8);   % integratiepad RX
    set(ax(i), 'YDir', 'normal', 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'Box', 'on', ...
        'XTick', -0.1:0.1:0.1, 'YTick', -0.2:0.1:0.2, 'XTickLabelRotation', 0, 'DataAspectRatio', [1 1 1]);
    title(ax(i), titles{i}, 'FontWeight', 'normal', 'Color', 'k'); xlabel(ax(i), 'x [m]');
end
ylabel(ax(1), 'y [m]'); set(ax(2:3), 'YTickLabel', []);
colormap(ax(1), parula); colormap(ax(2), parula); clim(ax(1), clim_H); clim(ax(2), clim_H);
colormap(ax(3), bwr(256)); clim(ax(3), [-1 1] * max(abs(dH(:))));
cb  = colorbar(ax(2), 'Color', 'k'); cb.Label.String  = 'H_{tot} [(mA/m)/A]';
cb3 = colorbar(ax(3), 'Color', 'k'); cb3.Label.String = '\DeltaH_{tot} [(mA/m)/A]';
fontsize(fig, 9, 'points');
for i = 1:3, ax(i).Position = pos{i}; end
cb.Units = 'centimeters'; cb.Position = cbpos{1}; cb3.Units = 'centimeters'; cb3.Position = cbpos{2};
exportgraphics(fig, out_png, 'Resolution', 600, 'BackgroundColor', 'white');
fprintf('Opgeslagen: %s\n', out_png);

%% ======================= Helpers =======================
function cmap = bwr(n)
    t = linspace(-1, 1, n).';
    blue = [0.23 0.30 0.75]; red = [0.71 0.02 0.15];
    cmap = (t < 0) .* ((1 + t) .* [1 1 1] - t .* blue) + (t >= 0) .* ((1 - t) .* [1 1 1] + t .* red);
end

% NEAR MAGNETIC FIELDS uit een NEC-2 .out, complexe (Hx, Hy, Hz) genormaliseerd op de TX-stroom.
function [x, y, z, Hc] = read_nh(f)
    txt = splitlines(fileread(f));
    ia = find(contains(txt, 'ANTENNA INPUT PARAMETERS'), 1);
    assert(~isempty(ia), 'Geen antennestroom in %s. Draai eerst NEC.', f);
    v = sscanf(txt{ia + 3}, '%f'); I = complex(v(5), v(6));
    in = find(contains(txt, 'NEAR MAGNETIC FIELDS'), 1);
    D = zeros(0, 9);
    for k = in+4:numel(txt)
        v = sscanf(txt{k}, '%f');
        if numel(v) ~= 9, break; end
        D(end+1, :) = v.'; %#ok<AGROW>
    end
    x = D(:, 1).'; y = D(:, 2).'; z = D(:, 3).';
    Hc = D(:, [4 6 8]) .* exp(1j * deg2rad(D(:, [5 7 9]))) / I;
end
