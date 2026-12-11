function k_eq = springequivilant(G,d,D,n)

%convert G from GPa to N/cm^2 since all lengths are in cm
%(1 GPa = 1e9 N/m^2 = 1e5 N/cm^2) -> spring rates come out in N/cm

Gn = G * 10^5;

%lengths
l1 = 22.2;
l2 = 11.7;
l3 = 12.9;
l4 = 1.8;
l5 = 0.7;
l6 = 1.6;

R = 10*0.165/(2*pi);   %pinion pitch radius: 10 teeth x 1.65 mm rack pitch

%helical spring rate: k = G d^4 / (8 Dm^3 n)
%D is the measured OUTER diameter, so mean coil diameter Dm = D - d
%n should be ACTIVE coils (end coils that are closed/hooked don't deflect)
%stiffness is always positive - a spring always resists moving its own end
Dm = D - d;
k1 = (Gn * d(1)^4) / (8 * Dm(1)^3 * n(1));
k2 = (Gn * d(2)^4) / (8 * Dm(2)^3 * n(2));
k3 = (Gn * d(3)^4) / (8 * Dm(3)^3 * n(3));

%K1 = rack spring (acts at the rack), K2 = main spring (end of long levers),
%K3 = small tray springs (at the platform corners)

%start first lumping
keq1 = k3/2;

%top corner: lump to the pivot (k*l4^2), then to the lever end below (/l1^2)
keq2T = keq1*(l4)^2;
Keq2B = keq1*(l4/l3)^2 * (l2)^2;

keq2 = Keq2B + keq2T;

keq3 =  (keq2 / l1^2 ) * 2 + k2; 

keq4 = keq3 * l5^2; 

keq5 = keq4 / l6^2 + k1;

k_eq = keq5 * R^2;


fprintf('Spring: %g\n', k_eq)
end