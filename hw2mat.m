function [x,y] = traj_calc(theta, vn, nop, xmax)

g = 32.2;
theta_rad = deg2rad(theta);
x = linspace(0,xmax,nop);
y = x .* tan(theta_rad) - 0.5 .* g .* (x ./ (vn .* cos(theta_rad))).^2;

[~, i] = min(abs(y(2:end)));

i = i + 1;

x = x(1:i);
y = y(1:i);

end

function min_dist = dist_calc(x,y,xc,yc)

dist = sqrt((x-xc).^2+(y-yc).^2);

[min_dist, i] = min(dist);

end

vn = 50;
nop = 100;
xmax = 80;
target = [60,5];
delta = 0.001;
angle = 45:delta:80;

for i = 1:length(angle)
    [x,y] = traj_calc(angle(i), vn, nop, xmax);
    min_dist(i) = dist_calc(x, y, target(1), target(2));
end

[min_dist, idx] = min(min_dist);
fprintf(" The best firing angle is: %5.2f [deg]\n", angle(idx));
fprintf("The min distance is: %5.2e [m]\n", min_dist);

[xb, yb] = traj_calc(angle(idx), vn, nop, xmax);

figure(1),
plot(xb,yb,'b-',target(1),target(2),'ro','Linewidth', 2, 'Markersize', 12);
grid on
xlabel('x [m]'); ylabel("y [m]");
title('Trajectory of Projectile')
legend('trajectory','Target')

