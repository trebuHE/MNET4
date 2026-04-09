function [x, x_history] = newton(x0, f, Jf, params)

    MAX_ITER = 100;
    DELTA = 1e-10;
    EPS = 1e-10;
    
    x = x0;
    x_history = x0;
    
    for k = 1:MAX_ITER
        fx = f(x, params);
        Jx = Jf(x, params);
        
        y = Jx \ fx;
        x_new = x - y;
        
        x_history = [x_history, x_new];
        
        if norm(f(x_new, params)) < DELTA && norm(x_new - x) < EPS
            x = x_new;
            return;
        end
        
        x = x_new;
    end
    warning('Newton did not converge');
end