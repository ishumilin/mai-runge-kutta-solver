program RungeKuttaSolver;

{ 4th-order Runge-Kutta for ODEs in mechanics labs }
{ Started Mar 2009 }

var
  t, y, h: real;  { time, value, step size }
  i, n: integer;  { loop vars }

{ Example ODE: dy/dt = y (exponential growth) }
function f_exp(t, y: real): real;
begin
  f_exp := y;
end;

{ Mechanics example: projectile dy/dt = -g - k*y (with drag) }
function f_projectile(t, y: real): real;
const
  g = 9.81; k = 0.1;
begin
  f_projectile := -g - k * y;
end;

{ Runge-Kutta solver procedure }
procedure solve_rk(f: function(t, y: real): real; t0, y0, h: real; n: integer);
var
  i: integer;
begin
  t := t0;
  y := y0;
  for i := 1 to n do
  begin
    rk_step(t, y, h, f);
    writeln('t = ', t:5:2, ' y = ', y:5:2);
  end;
end;

{ Runge-Kutta step }
procedure rk_step(var t, y: real; h: real; f: function(t, y: real): real);
var
  k1, k2, k3, k4: real;
begin
  k1 := h * f(t, y);
  k2 := h * f(t + h/2, y + k1/2);
  k3 := h * f(t + h/2, y + k2/2);
  k4 := h * f(t + h, y + k3);
  y := y + (k1 + 2*k2 + 2*k3 + k4)/6;
  t := t + h;
end;

begin
  writeln('Runge-Kutta Solver');
  
  { Example 1: Exponential }
  writeln('Exponential growth (analytical y=exp(t)):');
  solve_rk(f_exp, 0, 1, 0.1, 10);
  
  { Test: Compare last value to exp(1) ≈ 2.718 }
  if abs(y - exp(1)) < 0.01 then writeln('Test passed') else writeln('Test faild');
  
  { Example 2: Projectile velocity }
  writeln('Projectile with drag (initial v=50 m/s):');
  solve_rk(f_projectile, 0, 50, 0.1, 10);
  
  { Simple test: Velocity should decrease }
  if y < 50 then writeln('Basic test passed') else writeln('Test failed');
end.
