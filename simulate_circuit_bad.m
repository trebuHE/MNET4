clear; clc;

params.R  = 900;
params.Vt = 0.026;
params.Is = 1e-15;
params.E  = 3.3;

x0 = [3.0; 0.7; params.E/params.R];

[x_sol, x_history] = newton(x0, @f, @Jf_bad, params);

num_iter = size(x_history, 2);
errors = zeros(1, num_iter);
for j = 1:num_iter
    errors(j) = norm(x_history(:,j) - x_sol);
end

fig = figure;
set(fig, 'Color', 'white');
semilogy(0:num_iter-1, errors, 'r-o');
set(gca, 'Color', 'white', 'XColor', 'black', 'YColor', 'black', 'GridColor', 'black');
xlabel('Iteration');
ylabel('Error ||x^j - x_{ref}||_2');
title('Newton convergence (buggy Jacobian)', 'Color', 'black');
grid on;
exportgraphics(fig, 'convergence_buggy.png', 'Resolution', 600);