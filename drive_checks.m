% Two independent coursework checks. SI units except where indicated.
% Positive load velocity denotes lifting.
mass_kg = 5000;
radius_m = 0.60 / 2;
segments = 2;
ratio = 14;
velocity = [0.25, -0.45];
gain = segments * ratio / radius_m;
omega = gain .* velocity;
rpm = omega * 30 / pi;
J_load = mass_kg / gain^2; % Excludes rotating equipment
assert(all(abs(rpm - [222.82, -401.07]) < 0.005))
assert(abs(J_load - 0.5740) < 0.00005)
fprintf('Motor speeds: %.2f and %.2f rpm\n', rpm(1), rpm(2))
fprintf('Reflected load inertia: %.4f kg m^2\n', J_load)

% Single transformer in service after 20 percent growth.
P_MW = 8.0519;
Q_MVAr = 3.9226;
demand = hypot(P_MW, Q_MVAr) * 1.20;
ratings = [10, 12.5, 16];
selected = min(ratings(ratings >= demand));
assert(~isempty(selected) && selected == 12.5)
fprintf('Demand: %.4f MVA, spare capacity: %.4f MVA\n', demand, selected-demand)
