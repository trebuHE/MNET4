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