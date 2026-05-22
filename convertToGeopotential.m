% Convert geodetic altitude to geopotential altitude
function[H] = convertToGeopotential(Z)
global R_e
H = (R_e*Z)/(R_e+Z);
end