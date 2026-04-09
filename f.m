function fx = f(x, params)

fx = [1/params.R * (x(1) - x(2)) - x(3);
      -1/params.R * (x(1) - x(2)) + params.Is * (exp(x(2)/params.Vt) - 1);
      x(1) - params.E];
end