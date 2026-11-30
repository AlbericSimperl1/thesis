
clear; clc; close all;

% parameters
f = 10e6;
omega = 2 * pi * f;
mu0 = 4 * pi * 1e-7;

R = 0.15;
a = R;   % TX radius
b = R;   % RX radius

sigma = 4.5e5;
t = 0.2e-3; % thickness
mu_r = 1;

% material transmission
T_shield = @(l) shield_T(l, omega, mu0, mu_r, sigma, t);

% distances
d_scales = [0.1, 0.5, 1.0, 2.0];
d_vec = d_scales * R;

% angles
theta_deg = 0:5:85;
theta_rad = deg2rad(theta_deg);

% matrix: SE(aantal_afstanden, aantal_hoeken)
SE_dB = nan(length(d_vec), length(theta_deg));

for i = 1:length(d_vec)
    z0 = d_vec(i);
    fprintf('d = %.1f * R (z0 = %.4f m)...\n', d_scales(i), z0);

    for j = 1:length(theta_rad)
        th = theta_rad(j);

        if z0 - b * sin(th) <= t
            continue;
        end

        [flux_open, flux_shield] = calculate_flux(a, b, z0, th, T_shield, mu0);

        % SE as flux linkage ratio
        SE_dB(i, j) = 20 * log10(abs(flux_open / flux_shield));
    end
    fprintf('   geldig tot theta = %d graden\n', theta_deg(find(~isnan(SE_dB(i, :)), 1, 'last')));
end

% plotting
figure('Color', 'w', 'Position', [150, 150, 850, 520]);
plot(theta_deg, SE_dB(1, :), 'r-',  'LineWidth', 2, 'DisplayName', 'd = 0.1 R'); hold on;
plot(theta_deg, SE_dB(2, :), 'b--', 'LineWidth', 2, 'DisplayName', 'd = 0.5 R');
plot(theta_deg, SE_dB(3, :), 'g-.', 'LineWidth', 2, 'DisplayName', 'd = 1.0 R');
plot(theta_deg, SE_dB(4, :), 'm:',  'LineWidth', 2, 'DisplayName', 'd = 2.0 R');

grid on;
xlabel('Rx angle \theta (°)', 'FontSize', 12);
ylabel('SE (dB)', 'FontSize', 12);
title('SE vs \theta', 'FontSize', 13);
legend('Location', 'northeast', 'FontSize', 11);
xlim([0 89]);

exportgraphics(gcf, 'expression2.png', 'Resolution', 300, 'BackgroundColor', 'white');   % toegevoegd in matlab_thesis

% fucntions

function [Phi_open, Phi_shield] = calculate_flux(a, b, z0, theta, T_shield, mu0)
    % z-component van de normaalvector bij rotatie om y-as
    % n_z by rotating about y
    Nr = 20; Na = 60;
    [gx, gw] = gauss_legendre(Nr);
    r = b * (gx + 1) / 2;
    al = (0:Na-1) * 2 * pi / Na;
    rr = r * ones(1, Na);
    aa = ones(Nr, 1) * al;
    wA = (gw * b / 2 .* r) * ones(1, Na) * (2 * pi / Na);

    x = rr .* cos(aa) * cos(theta);
    y = rr .* sin(aa);
    z = z0 - rr .* cos(aa) * sin(theta);
    x = x(:).'; y = y(:).'; z = z(:).'; wA = wA(:).';
    rho = hypot(x, y);
    n = [sin(theta), 0, cos(theta)];

    % upperbound e^(-lambda*z0) damping
    h = 2 * pi / (a + b) / 20;
    l = (1:ceil(40 / min(z) / h)).' * h;   % lambda = 0 contributes nothing
    wl = h * ones(size(l)); wl(end) = h / 2;

    % 2d integral over lambda and alpha
    base = (mu0 * a / 2) * l .* besselj(1, l * a) .* wl;
    W = [base, base .* T_shield(l)];          % column 1: open, column 2: shielded

    Phi = zeros(2, 1);
    chunk = max(1, floor(2e6 / numel(l)));
    for s = 1:chunk:numel(rho)
        idx = s:min(s + chunk - 1, numel(rho));
        E = exp(-l * z(idx));
        Br = W.' * (besselj(1, l * rho(idx)) .* E);
        Bz = W.' * (besselj(0, l * rho(idx)) .* E);
        Bn = Br .* ((x(idx) * n(1) + y(idx) * n(2)) ./ rho(idx)) + Bz * n(3);
        Phi = Phi + Bn * wA(idx).';
    end
    % total flux
    Phi_open = Phi(1);
    Phi_shield = Phi(2);
end

function T = shield_T(l, omega, mu0, mu_r, sigma, t)
    % propagation constants
    tau = sqrt(l.^2 + 1j * omega * mu0 * mu_r * sigma);
    K = tau ./ l;
    C = 1 ./ ((K + mu_r).^2 - (K - mu_r).^2 .* exp(-2 * t * tau));
    % material transmission
    T = 4 * mu_r * K .* C .* exp(-t * (tau - l));
end

function [x, w] = gauss_legendre(N)
    beta = 0.5 ./ sqrt(1 - (2 * (1:N-1)).^(-2));
    [V, D] = eig(diag(beta, 1) + diag(beta, -1));
    [x, k] = sort(diag(D));
    w = 2 * V(1, k).'.^2;
end
