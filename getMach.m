% Take TAS as kts and geodetic altitude Z in ft -> Return M and dynamic
% pressure q_bar in Pascal
function[Mach, q_bar] = getMach(TAS,Z)
global R
global gammaNonCompressible
global m_to_ft
% Convert to SI
TAS_SI = TAS*0.514444;
Z_SI = Z/m_to_ft;

H = convertToGeopotential(Z_SI);
const = getReferenceConstantsForAltitude(H);
T = getTemperature(const, H);

a = sqrt(R*T*gammaNonCompressible);

Mach = TAS_SI/a;
density = getDensityNonCompressible(const, H);
p = getStaticPressure(const, H);

q_bar = p*((1+Mach^2*(gammaNonCompressible-1)/2)^(gammaNonCompressible/(gammaNonCompressible-1))-1);
end