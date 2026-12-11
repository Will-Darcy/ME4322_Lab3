function F_eq = equivilantforce (Force)

%assume each corner holds 1/4th of the weight
F1 = Force/4;

%lenghts
l1 = 22.2;
l2 = 11.7;
l3 = 12.9;
l4 = 1.8;
l5 = 0.7;
l6 = 1.6;

R = 10*0.165/(2*pi);   %pinion pitch radius: 10 teeth x 1.65 mm rack pitch

%Forces move through a lever with the FIRST power of the length ratio
%(springs and masses use the square). Lump to the pivot as a torque
%(F*l), then to the lever end (/l).

%top corner: torque about pivot
Feq1T = F1 * l4;
%bottom corner: to end of bottom lever (l4/l3), then torque about top pivot (*l2)
Feq1B = F1 * (l4/l3) * l2;

Feq1 = Feq1B + Feq1T;

%force at end of long lever (where the main spring is), x2 for both sides
Feq2 = (Feq1 / l1) * 2;

%through the second lever
Feq3 = Feq2 * l5;

Feq4 = Feq3 / l6;

%force on rack -> torque on pinion (N*cm)
F_eq = Feq4 * R;

fprintf('Torque on pinion: %g N*cm\n', F_eq)

end