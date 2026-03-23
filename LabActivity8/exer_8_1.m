% exer_8_1 — Pole-zero map & BIBO classifier

function exer_8_1(A, B)

    %--- Input Validation ----
    if isempty(A) || isempty(B)
        error('Vectors A and B must not be empty.');
    end
    if all(B == 0)
        error('Denominator B must not be all-zero.');
    end

    %--- Provide the length of the z-sample ----
    N = length(B) - 1;
    M = length(A) - 1;

    %--- Get the roots for the poles and zeros ---
    poles    = roots(B);
    zeros_tf = roots(A);

    %--- Pole magnitudes & tolerance -------
    mag = abs(poles);
    tol = 1e-10;

    % ====== Plot the pole-zero map =================== 
    fprintf('\n================================================\n');
    fprintf('  BIBO Stability Analysis\n');
    fprintf('  A (num) = %s\n', mat2str(A));
    fprintf('  B (den) = %s\n', mat2str(B));
    fprintf('================================================\n');
    fprintf('System order  : %d\n', N);
    fprintf('Numerator deg : %d\n', M);

    %--- Print pole table ------------------------------------
    fprintf('\n%-4s  %-28s  %-10s  %-12s\n', '#', 'Pole value', '|pole|', 'Location');
    fprintf('%s\n', repmat('-', 1, 60));
    for k = 1:length(poles)
        if     mag(k) < 1 - tol, loc = 'inside';
        elseif mag(k) > 1 + tol, loc = 'OUTSIDE';
        else,                      loc = 'ON circle';
        end
        fprintf('%-4d  %+8.4f %+8.4fi        %-10.6f  %s\n', k, real(poles(k)), imag(poles(k)), mag(k), loc);
    end

    %--- Set condition boundaries ----- 
    if any(mag > 1 + tol)
        verdict = 'UNSTABLE';
        vcolor  = [0.80 0.12 0.12];
        reason  = 'One or more poles lie outside the unit circle.';
    elseif any(abs(mag - 1) <= tol)
        verdict = 'MARGINALLY UNSTABLE';
        vcolor  = [0.75 0.42 0.00];
        reason  = 'At least one pole lies on the unit circle.';
    else
        verdict = 'STABLE';
        vcolor  = [0.23 0.55 0.09];
        reason  = 'All poles lie strictly inside the unit circle.';
    end

    fprintf('\nVerdict : %s\n', verdict);
    fprintf('Reason  : %s\n\n', reason);

    %--- Pole-zero map figure ---
    theta = linspace(0, 2*pi, 400);
    axlim = max([1.6, max(mag) * 1.3]);

    figure('Name', 'Pole-Zero Map', 'NumberTitle', 'off');
    hold on; grid on; axis equal;

    plot(cos(theta), sin(theta), 'k--', 'LineWidth', 1.2, 'DisplayName', 'Unit circle', 'Color', 'W');
    plot([-axlim axlim], [0 0], 'k-', 'LineWidth', 0.5, 'Color', 'W');
    plot([0 0], [-axlim axlim], 'k-', 'LineWidth', 0.5, 'Color', 'W');

    if ~isempty(zeros_tf)
        plot(real(zeros_tf), imag(zeros_tf), 'bo', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Zeros');
    end

    plot(real(poles), imag(poles), 'x', 'Color', vcolor, 'MarkerSize', 12, 'LineWidth', 2.5, 'DisplayName', 'Poles');

    title(sprintf('Pole-Zero Map  —  %s', verdict), 'Color', vcolor, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Real axis'); ylabel('Imaginary axis');
    xlim([-axlim axlim]); ylim([-axlim axlim]);
    legend('Location', 'best');
    hold off;
end