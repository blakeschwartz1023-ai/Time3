% Ex 1

fname = 'EGR115_Grades.xlsx';
sname = 'Quiz#3';
T = readtable(fname,'Sheet',sname);
figure(1)
plot(T.Grade,'o')
ylabel('Grade (%)');
ylim([0 100]);
grid on

for i = 1:height(T)   
    if T.Grade(i) >= 80
        T.Letter(i) = "Pass";
    else
        T.Letter(i) = "Fail";
    end
end

sname_new = 'LetterGrade';
writetable(T, fname, 'Sheet', sname_new);
fprintf('Grades processed and saved to sheet: %s\n', sname_new);

%Ex 2 

Rn = 1;
T = 1;
a = 0.05;

t = 0:0.01:30;
R = Rn*exp(-a*t);
x = R.*cos(t/T);
y = R.*sin(t/T);

figure(2)
plot3(x,y,t)
grid on
xlabel('X [m]');
ylabel('Y [m]');
zlabel('Time [sec]');

figure(3)
plot3(x,y,t)
grid on
view(2)
axis equal
xlabel('X [m]');
ylabel('Y [m]');
zlabel('Time [sec]');

% Ex 3
x = -5:0.2:5;
y = -5:0.2:5;

[X, Y] = meshgrid(x, y);

Z = cos(X) .* sin(Y);
figure(4)
mesh(X, Y, Z)
title('3D Mesh Plot')
xlabel('X'); ylabel('Y'); zlabel('Z');
colorbar

%Ex 4 

figure(5)
surf(X, Y, Z)
title('3D Surface Plot')
xlabel('X'); ylabel('Y'); zlabel('Z')
colorbar

%Ex 5

figure(6)
scatter3(X, Y, Z)
title('3D Scatter Plot')
xlabel('X'); ylabel('Y'); zlabel('Z');
colorbar

% Ex 6

% clear; close all; clc;
load('states_2bp.mat')
[x,y,z]=sphere;
x=x*6378; y=y*6378; z=z*6378;

figure(7)
surf(x,y,z);
hold on

plot3(S(:,1),S(:,2),S(:,3))
hold off
axis equal
xlabel('X (km)')
ylabel('Y (km)')
zlabel('Z (km)')
grid on

% Ex 7

% clear; close all; clc;
load('states_2bp.mat')

figure(8)
h1 = gca;
earth_sphere(h1,'km');
hold on
plot3(S(:,1),S(:,2),S(:,3))
hold off
axis equal
xlabel('X (km)')
ylabel('Y (km)')
zlabel('Z (km)')
grid on
