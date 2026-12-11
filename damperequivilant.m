function D_eq = damperequivilant (B1, B2, B3)
%Lumps the damping to the pinion. Dampers move through the levers exactly
%like springs (squared length ratios), so this follows springequivilant.m.
%  B1 = friction where the plate rests on the levers (each corner), N*s/cm
%  B2 = friction at the end of the long levers / main spring,       N*s/cm
%  B3 = friction where the rack slides,                             N*s/cm
%Output is in N*cm*s/rad, the same units as K (N*cm/rad) and F (N*cm).

%lengths
l1 = 22.2;
l2 = 11.7;
l3 = 12.9;
l4 = 1.8;
l5 = 0.7;
l6 = 1.6;

R = 10*0.165/(2*pi);   %pinion pitch radius: 10 teeth x 1.65 mm rack pitch

%top corner: lump to the pivot (B*l4^2)
DeqT = B1 * l4^2;
%bottom corner: to end of bottom lever (l4/l3)^2, then about top pivot (*l2^2)
DeqB = B1 * (l4/l3)^2 * l2^2;

%to the end of the long lever (/l1^2), x2 for both sides, plus B2 there
Deq1 = (DeqT + DeqB) / l1^2 * 2 + B2;

%through the pivot lever, plus B3 at the rack
Deq2 = Deq1 * (l5/l6)^2 + B3;

%rack -> pinion rotation
D_eq = Deq2 * R^2;

fprintf('Damping: %g N*cm*s/rad\n', D_eq)
end
