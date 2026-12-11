function J_eq = equivilantmass(mrack, mrod1, mrod2, msmallrod, mcirlce, mwasher)

m1 = .25*mrack;

%lenths
l1 = 22.2;
l2 = 11.7;
l3 = 12.9;
l4 = 1.8;
l5 = 0.7;
l6 = 1.6;

r1 = (12.4-2)/2;
r2 = 1;

m2 = l5/(l5+l6) * msmallrod;
m3 = l6/(l6+l5) * msmallrod;

R = 10*0.165/(2*pi);   %pinion pitch radius: 10 teeth x 1.65 mm rack pitch

%mass moment of inertias
j1 = (mrod1/2) * l1^2 / 3;
j2 = mrod2/3 * l3^2;

j3 = ((m2/3 * l5^2) + (m3/3 * l6^2));


%calulate first lumping

%top corner mass + top lever + bottom lever + bottom corner mass, all
%referred to the end of the long lever (same lever chain as the springs)
jeq1 = m1*(l4/l1)^2 + j1 / (l1^2)  + (j2/(l3^2)) * (l2/l1)^2 ...
     + m1*(l4/l3)^2 * (l2/l1)^2;

%second lumping

jeq2 = ((2*jeq1) * l5^2 + j3) / l6^2;

%thrid lumping

%masses are in g and lengths in cm -> g*cm^2.
%x0.001 converts g to kg; x0.01 more so units match torque in N*cm
%(N*cm = kg*m*cm/s^2), giving J in kg*m*cm
J_eq = (jeq2 * R^2 + (mcirlce * r1^2)/2 + (mwasher * r2^2)/2) * 0.001 * 0.01;
fprintf('Inertia: %g kg*m*cm\n', J_eq)
end