function[T] = getTemperature(const, H)
T_R = const("temperature");
gamma_R = const("gamma");
H_R = const("H");

T = T_R+gamma_R*(H-H_R);
end