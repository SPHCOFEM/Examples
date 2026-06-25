Fi = [0.000000e+00 0.000000e+00
      5.000000e-01 3.000000e+00
      2.000000e+00 2.000000e+00];
  
Fo = load('fun_out.txt');

plot(Fi(:, 1), Fi(:, 2), 'b-', 'LineWidth', 1), hold on
plot(Fo(:, 2), Fo(:, 3), 'k:', 'LineWidth', 2)
