clear; clc;

params.R  = 900;
params.Vt = 0.026;
params.Is = 1e-15;
params.E  = 3.3;

x0 = [3.0; 0.7; params.E/params.R];

[x_sol, x_history] = newton(x0, @f, @Jf, params);

fprintf('v1 = %.6f V\n', x_sol(1));
fprintf('v2 = %.6f V\n', x_sol(2));
fprintf('I  = %.6e A\n', x_sol(3));

num_iter = size(x_history, 2);
errors = zeros(1, num_iter);

for j = 1:num_iter
    errors(j) = norm(x_history(:,j) - x_sol);
end

fig = figure;
set(fig, 'Color', 'white');

ax = semilogy(0:num_iter-1, errors, 'b-o');
set(gca, 'Color', 'white', 'XColor', 'black', 'YColor', 'black', 'GridColor', 'black');

xlabel('Iteration');
ylabel('Error ||x^j - x_{ref}||_2');
title('Newton convergence', 'Color', 'black');
grid on;

%exportgraphics(fig, 'convergence.png', 'Resolution', 600);

% remove last element - error of reference point is 0 which breaks log
errors_fit = errors(errors > 0);
K = length(errors_fit) - 1;

A = [log(errors_fit(1:K)'), ones(K, 1)];
B = log(errors_fit(2:K+1)');

coeffs = A \ B;
alpha = coeffs(1);

fprintf('Estimated convergence rate alpha = %.4f\n', alpha);