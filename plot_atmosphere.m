function [] = plot_atmosphere()
global m_to_ft
global R
global gammaNonCompressible
Z = linspace(-2000, 30000, 1000);

H = arrayfun(@convertToGeopotential, Z);
const = arrayfun(@getReferenceConstantsForAltitude, H, "UniformOutput", false);

T_cell = arrayfun(@(c, h) getTemperature(c{1}, h), const, H, "UniformOutput",false);
T = cell2mat(T_cell);

P_cell = arrayfun(@(c, h) getStaticPressure(c{1}, h), const, H, "UniformOutput",false);
P = cell2mat(P_cell);

density_cell = arrayfun(@(c, h) getDensityNonCompressible(c{1}, h), const, H, "UniformOutput",false);
density = cell2mat(density_cell);

a = sqrt(R*T.*gammaNonCompressible);

figure
plot(Z, a);
xlabel("Geometric Altitude Z in meters");
ylabel("Speed of sound in m/s")
end

