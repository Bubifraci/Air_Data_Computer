function[p] = getStaticPressure(const, H)
global R
global g
gamma_R = const("gamma");
p_R = const("pressure");
T_R = const("temperature");
H_R = const("H");
isPolytropic = const("isPolytropic");

if (isPolytropic == 1)
    exponent = -g/(R*gamma_R);
    p = p_R*(1+(gamma_R/(T_R))*(H-H_R))^exponent;
else
    exponent = -((g*(H-H_R))/(R*T_R));
    p = p_R*exp(exponent);

end