clear
clc

t = 0.5;

x0 = 100;
x20 = -5;
m = 1;
u0 = 0.5;

x1 = 1/2 * u0 / m  * t^2 + x20 * t + x0

x2 = 1 / m * u0 * t + x20
