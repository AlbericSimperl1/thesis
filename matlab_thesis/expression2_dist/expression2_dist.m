% Loop-to-loop SE (expression 2) voor coaxiale lussen (theta = 0) als functie van afstand d.
% Zelfde definitie als Moser SE2 (phdLirim Fig. 2.11/2.12) en Qin & Jiao (2022) vgl. (9)-(11).
% Run vanuit deze map:  matlab -licmode onlinelicensing -batch "expression2_dist"
clear; clc; close all;

mu0 = 4*pi*1e-7;
sigma = 4.4e5; t = 0.2e-3; mu_r = 1;      % Tabel 2.1 phdLirim
d_vec = logspace(-2, 0, 60);              % loop-to-loop afstand 0.01 .. 1 m (incl. t), log-gespaceerd
Rs = [0.15, 0.5];                         % TX = RX straal
fs = [1e6, 10e6];

% self-check: zonder geleiding laat het schild alles door (T = 1)
assert(abs(shield_T(5, 2*pi*1e6, mu0, 1, 0, t) - 1) < 1e-12);

SE = zeros(numel(fs), numel(Rs), numel(d_vec));
for m = 1:numel(fs)
    T_shield = @(l) shield_T(l, 2*pi*fs(m), mu0, mu_r, sigma, t);
    for k = 1:numel(Rs)
        for i = 1:numel(d_vec)
            [fo, fsh] = coax_flux(Rs(k), Rs(k), d_vec(i), T_shield, mu0);
            SE(m, k, i) = 20*log10(abs(fo/fsh));
        end
        fprintf('f = %2g MHz, R = %.2f m: SE(0.01 m) = %.1f dB, SE(1 m) = %.1f dB\n', ...
            fs(m)/1e6, Rs(k), SE(m, k, 1), SE(m, k, end));
    end
end

%% Figuur
% Assen manueel in cm (zoals compare_open_lat.m): in -batch negeert MATLAB de figuurgrootte.
fig = figure('Color', 'w', 'Units', 'centimeters', 'Position', [2 2 16 6.5]);
if exist('theme', 'file'), theme(fig, 'light'); end
cols = [0 0.447 0.741; 0.850 0.325 0.098];
pos = {[1.3 1.1 6.4 4.8], [9.3 1.1 6.4 4.8]};
for k = 1:numel(Rs)
    ax = axes(fig, 'Units', 'centimeters', 'Position', pos{k}, 'Color', 'w', ...
        'XColor', 'k', 'YColor', 'k'); hold(ax, 'on');
    for m = 1:numel(fs)
        plot(ax, d_vec, squeeze(SE(m, k, :)), '-', 'Color', cols(m, :), 'LineWidth', 1.5, ...
            'DisplayName', sprintf('%g MHz', fs(m)/1e6));
    end
    xline(ax, Rs(k), '--', 'Color', [0.4 0.4 0.4], 'LineWidth', 1, ...
        'DisplayName', sprintf('d = R = %.2f m', Rs(k)));
    set(ax, 'FontSize', 9, 'Box', 'on', 'XGrid', 'on', 'YGrid', 'on', 'GridAlpha', 0.15, ...
        'XLim', [0 1], 'YLim', [0 80], 'XTick', 0:0.2:1, 'YTick', 0:10:80);
    xlabel(ax, 'd (m)'); ylabel(ax, 'SE (dB)');
    title(ax, sprintf('(%c) R = %.2f m', 'a' + k - 1, Rs(k)), 'FontWeight', 'normal');
    legend(ax, 'Location', 'southeast', 'Color', 'w', 'EdgeColor', 'none');
end
exportgraphics(fig, 'expression2_dist.png', 'Resolution', 300, 'BackgroundColor', 'white');

%% Functies

function [Phi_open, Phi_shield] = coax_flux(a, b, d, T_shield, mu0)
    % Flux door coaxiale RX-schijf (straal b) op afstand d van TX-lus (straal a, I = 1 A).
    % Integraal over rho analytisch: int_0^b J0(l rho) rho drho = b J1(l b) / l, dus
    % Phi = pi a b mu0 int J1(l a) J1(l b) e^(-l d) T(l) dl  (Qin & Jiao vgl. (9)-(10)).
    h = 2*pi / (a + b) / 20;               % ~20 punten per Bessel-oscillatie
    l = (1:ceil(40 / d / h)).' * h;         % e^(-l d) < e^-40 voorbij de grens; l = 0 draagt 0 bij
    w = h * ones(size(l)); w(end) = h/2;    % trapezium
    g = pi * a * b * mu0 * besselj(1, l*a) .* besselj(1, l*b) .* exp(-l*d) .* w;
    Phi_open   = sum(g);
    Phi_shield = sum(g .* T_shield(l));
end

function T = shield_T(l, omega, mu0, mu_r, sigma, t)
    % Moser-transmissie van een oneindige plaat (dikte t), referentie e^(-l d) over de volle afstand
    tau = sqrt(l.^2 + 1j * omega * mu0 * mu_r * sigma);
    K = tau ./ l;
    C = 1 ./ ((K + mu_r).^2 - (K - mu_r).^2 .* exp(-2 * t * tau));
    T = 4 * mu_r * K .* C .* exp(-t * (tau - l));
end
