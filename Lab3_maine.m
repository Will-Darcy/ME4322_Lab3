clc
clear


%We want Mx'' + Bx' + Kx = F(t)

%values for springs
G = 74; %GPa
d = [0.09, 0.2, 0.02]; %cm
D = [.9, 1.6, 0.6]; %cm, OUTER diameter (mean = D - d)
n = [9, 6.5, 39];     %ACTIVE coils - don't count closed/hooked end coils

%Masses
mrack       = 596.91;
mrod1       = 104.57;
mrod2       = 21.34;
msmallrod   = 1.43;
mcirlce     = 8.50;
mwasher     = 1.85;

%damping coefficients
B1 = 0.1;
B2 = 0.1;
B3 = 0.2;

%Lb to Newtons
Lb = 200;
Force = Lb * 4.44822;

%Values of diff parameters M_eq and so on

M = equivilantmass(mrack, mrod1, mrod2, msmallrod, mcirlce, mwasher); %kg*m*cm
K = springequivilant(G, d, D, n); %N*cm/rad
B = damperequivilant(B1, B2, B3); %N*cm*s/rad (needs friction values per part)

%Damping found from the real scale's response instead (pick ONE):
%  - dial settles WITHOUT overshoot: time how long it takes to settle, ts (s)
%        B = K*ts/4;
%  - dial overshoots then settles: measure overshoot as a fraction of the
%    final reading, OS (e.g. 10 lb past 200 lb -> OS = 0.05)
%        zeta = -log(OS)/sqrt(pi^2 + log(OS)^2);  B = 2*zeta*sqrt(K*M);
%  critical damping (fastest settling with no overshoot) is 2*sqrt(K*M)
%B = 1;
fprintf('Damping ratio zeta = %.2f (1 = critical)\n', B/(2*sqrt(K*M)))
F = equivilantforce(Force); %N*cm (torque on pinion)

%final (steady-state) dial angle
fprintf('Steady-state dial angle: %.1f deg\n', F/K * 180/pi)

syms x(t) % x(t) is the x in Mx'' + Bx' + Kx = F

eqn1 = M*diff(x,t,2) + B*diff(x,t) + K*x == F;
%Note: in the above eq, x'' is written as diff(x,t,2)
% x' is diff(x,t)

Dx=diff(x,t);

%specifying initial conditions
initialCon = [x(0) == 0, Dx(0) == 0];

%solving for X(t)
solutionX = dsolve(eqn1,initialCon);

%solving for V(t) - Velocity as function of time
solutionV = diff(solutionX);

%Solve for A(t) - Acceleration as func of time
solutionA = diff(solutionV);

%Plotting dial angle in degrees between times 0 and 20s
fplot(solutionX*180/pi, [0 2])
xlabel('Time (s)'); ylabel('Dial angle (deg)')

%Plotting V(t), or x', between times 0 and 10s
%fplot(solutionV,[0 10]);

%Plotting A(t), or x'', between times 0 and 10s
%fplot(solutionA,[0 10]);