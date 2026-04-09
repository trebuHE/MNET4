function J = Jf_bad(x, params)

J = [ 1/params.R, -1/params.R, -1;
     -1/params.R, 1/params.R + 0.5*(params.Is/params.Vt)*exp(x(2)/params.Vt), 0;
     1, 0, 0];

end