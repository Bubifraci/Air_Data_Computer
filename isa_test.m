function [] = isa_test()
global m_to_ft
% Z and H in meters, T in Kelvin, P in Pascal, density in kg/m³
ISA_Troposphere = dictionary(["Z", "H", "T", "P", "density"], [10000, 9984, 223.252, 2.6499*10^4, 4.1351*10^(-1)]);
ISA_LowerStratosphere = dictionary(["Z", "H", "T", "P", "density"], [15000, 15035, 216.650, 1.2044*10^4, 1.9367*10^(-1)]);
ISA_UpperStratosphere = dictionary(["Z", "H", "T", "P", "density"], [25000, 25099, 221.650, 2.5110*10^3, 2.4781*10^(-2)]);

% Calculate values with own equations
[T_Troposphere, p_Troposphere, density_Troposphere, a_Troposphere] = getAtmosphereData(convertToGeometric(9984)*m_to_ft);
[T_LowerStratosphere, p_LowerStratosphere, density_LowerStratosphere, a_LowerStratosphere] = getAtmosphereData(convertToGeometric(15035)*m_to_ft);
[T_UpperStratosphere, p_UpperStratosphere, density_UpperStratosphere, a_UpperStratosphere] = getAtmosphereData(convertToGeometric(25099)*m_to_ft);

% Save differences in dictionaries
difference_Troposphere = dictionary(["dT", "dP", "dDensity"], [ISA_Troposphere("T")-T_Troposphere, ISA_Troposphere("P")-p_Troposphere, ISA_Troposphere("density")-density_Troposphere]);
difference_LowerStratosphere = dictionary(["dT", "dP", "dDensity"], [ISA_LowerStratosphere("T")-T_LowerStratosphere, ISA_LowerStratosphere("P")-p_LowerStratosphere, ISA_LowerStratosphere("density")-density_LowerStratosphere]);
difference_UpperStratosphere = dictionary(["dT", "dP", "dDensity"], [ISA_UpperStratosphere("T")-T_UpperStratosphere, ISA_UpperStratosphere("P")-p_UpperStratosphere, ISA_UpperStratosphere("density")-density_UpperStratosphere]);

% Print the differences
disp("Differences for Troposphere at 10km height: ")
disp("Difference in Temperature [Kelvin], " + difference_Troposphere("dT") + "; Relative deviation: " + (difference_Troposphere("dT")/ISA_Troposphere("T")) + "%");
disp("Difference in Pressure [Pascal], " + difference_Troposphere("dP") + "; Relative deviation: " + (difference_Troposphere("dP")/ISA_Troposphere("P")) + "%");
disp("Difference in Density [kg/m³], " + difference_Troposphere("dDensity") + "; Relative deviation: " + (difference_Troposphere("dDensity")/ISA_Troposphere("density")) + "%");

disp(" ");

disp("Differences for Lower Stratosphere at 15km height: ");
disp("Difference in Temperature [Kelvin], " + difference_LowerStratosphere("dT") + "; Relative deviation: " + (difference_LowerStratosphere("dT")/ISA_LowerStratosphere("T")) + "%");
disp("Difference in Pressure [Pascal], " + difference_LowerStratosphere("dP") + "; Relative deviation: " + (difference_LowerStratosphere("dP")/ISA_LowerStratosphere("P")) + "%");
disp("Difference in Density [kg/m³], " + difference_LowerStratosphere("dDensity") + "; Relative deviation: " + (difference_LowerStratosphere("dDensity")/ISA_LowerStratosphere("density")) + "%");

disp(" ");

disp("Differences for Upper Stratosphere at 25km height: ");
disp("Difference in Temperature [Kelvin], " + difference_UpperStratosphere("dT") + "; Relative deviation: " + (difference_UpperStratosphere("dT")/ISA_UpperStratosphere("T")) + "%");
disp("Difference in Pressure [Pascal], " + difference_UpperStratosphere("dP") + "; Relative deviation: " + (difference_UpperStratosphere("dP")/ISA_UpperStratosphere("P")) + "%");
disp("Difference in Density [kg/m³], " + difference_UpperStratosphere("dDensity") + "; Relative deviation: " + (difference_UpperStratosphere("dDensity")/ISA_UpperStratosphere("density")) + "%");
end

