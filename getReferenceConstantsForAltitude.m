% Get constants based on reference altitude (H in m!)
function[const] = getReferenceConstantsForAltitude(H)
H = H/1000;
troposphere = dictionary(["temperature", "density", "pressure", "H", "gamma", "isPolytropic"], [288.15, 1.225, 101325, 0, -6.5*10^(-3), 1]);
lower_stratosphere = dictionary(["temperature", "density", "pressure", "H", "gamma", "isPolytropic"], [216.65, 0.364, 22632, 11000, 0, 0]);
upper_stratosphere = dictionary(["temperature", "density", "pressure", "H", "gamma", "isPolytropic"], [216.65, 0.0888, 5474.88, 20000, 0.001, 1]);

if (-2 <= H) && (H < 11)
    disp("Values for Troposphere");
    const = troposphere;
elseif (11 <= H) && (H < 20)
    disp("Values for Lower Stratosphere");
    const = lower_stratosphere;
else
    disp("Values for Upper Stratosphere");
    const = upper_stratosphere;
end
end