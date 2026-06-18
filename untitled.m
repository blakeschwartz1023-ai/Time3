clear; close all; clc

load('216_Kleopatra_2018_model_in_structure.mat')
load('states.mat')

new_var = asteroid.volume;
disp(new_var)

new_var2 = asteroid.mass;
disp(new_var2)

fv = stlread('Kleopatra.stl');

patch(fv,'FaceColor',      [0.8 0.8 1.0], ...
         'EdgeColor',      'none',       ...
         'FaceLighting',   'gouraud',    ...
         'AmbientStrength', 0.15);

%%
camlight('headlight');
material('dull');

axis('image');
view([135 135 70]);

hold on



[X,Y,Z] = ellipsoid(0,0,0,150,70,50);
s = surf(X,Y,Z,'FaceAlpha',0.3);
s.EdgeColor = 'none';
hold on



plot3(xx(1,:),xx(2,:),xx(3,:),'-.','color','g','LineWidth',3)
set(gca,'FontSize',15)
hold on



scatter1 = scatter3(xx(1,1),xx(2,1),xx(3,1),100,'filled');
scatter1.MarkerEdgeColor = 'r';
scatter1.MarkerFaceColor = 'r';
hold on



scatter1 = scatter3(xx(1,end),xx(2,end),xx(3,end),100,'filled');
scatter1.MarkerEdgeColor = 'b';
scatter1.MarkerFaceColor = 'b';
set(gca,'FontSize',10)
xlabel('x (km)','FontSize',20)
ylabel('y (km)','FontSize',20)
zlabel('z (km)','FontSize',20)
grid on
legend('Asteroid','Ellipsoid Constraint','Spacecraft Trajectory', ...
'Initial Position','Final Position')