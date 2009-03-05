program RungeKuttaSolver;

{ 4th-order Runge-Kutta for ODEs in mechanics labs }
{ Started Mar 2009 }

var
  t, y, h: real;  { time, value, step size }

{ Placeholder for ODE function, e.g. dy/dt = f(t,y) }
function f(t, y: real): real;
begin
  f := 0;  { TODO: Implement }
end;

{ Runge-Kutta step }
procedure rk_step(var t, y: real; h: real);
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
  { TODO: Main loop and examples }
  writeln('Runge-Kutta Solver');
end.