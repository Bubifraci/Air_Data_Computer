% Convert geopotential altitude to geodetic altitude
function[Z] = convertToGeopotential(H)
global R_e
Z = -(H*R_e)/(H-R_e);
end