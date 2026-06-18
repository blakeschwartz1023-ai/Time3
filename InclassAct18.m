% Ex 1

clear

simple_square = @(x) x*x;
test = 2;
out1 = my_square(test);
disp(out1)
out2 = simple_square(test);
disp(out2)

function y = my_square(x)
y = x*x;
end

% Ex 2

parabola = @(x,a,b) a*x.^2 + b;

result = parabola(5, 2, 10);   

x = linspace(0,10,100);
y = parabola(x,2,10);
figure(1)
plot(x,y);

%ex 3

clear
g = 32.2;
traj = @(x, vn, theta_rad) x .* tan(theta_rad) - ...
    (0.5 * g * (x ./ (vn * cos(theta_rad))).^2);

vn = 50;                 
theta_rad = deg2rad(45); 
x = linspace(0,80,100);

y = traj(x, vn, theta_rad);

figure(2)
plot(x,y); 

%ex 4 

k = 1;
for i = 1: length(x)
    if y(i) >=0
        yn(k)=y(i); xn(k)=x(i);
        k = k + 1;
    end
end

figure(3),
plot(xn,yn);