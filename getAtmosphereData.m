function [T, p, density, a] = getAtmosphereData(Z)
global R
global gammaNonCompressible
% Convert to SI
Z_SI = Z*0.3048;

H = convertToGeopotential(Z_SI);
const = getReferenceConstantsForAltitude(H);
T = getTemperature(const, H);
a = sqrt(R*T*gammaNonCompressible);
density = getDensityNonCompressible(const, H);
p = getStaticPressure(const, H);
end

