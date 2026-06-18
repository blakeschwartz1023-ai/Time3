figure(1)
x = 0:2*pi/100:2*pi;

ys = sin(x);
yc = cos(x);

plot(x,ys,'r-',x,yc,'b-','LineWidth',2);

xlabel('Angle [rad]' ); ylabel('Values');
title('Task1: Trigonometric Function Plots');

xlim([0 2*pi])
legend('sin','cos'); grid on;

figure(2)



x2 = linspace(0,2*pi,50);
yt = tan(x2);

plot(x,ys,'r-');
hold on;
plot(x,yc,'b-');
hold on;
plot(x2,yt,'k-');
hold off;

xlabel('Angle [rad]' ); ylabel('Values');
title('Task1: Trigonometric Function Plots');

xlim([0 2*pi])
legend('sin','cos','tan'); grid on;

xlim([0 2*pi]); ylim([-2 2]);

xx = linspace(0, 0.49*pi,50);

figure(3)




ysc = sin(xx)./cos(xx);
yt = tan(xx);


plot(xx,ysc,'ro-',xx,yt,'b-');

legend('sin/cos','tan'); grid on;

xlim([0 0.5*pi]); 
ylim([-10 20]);

figure(4)

xx = linspace(0, 2*pi, 100);

ys = sin(xx);
yy = ys.^2+yc.^2;

plot(xx,ys,'r',xx,yc,'b',xx,yy,'k');

xlabel('Angle [rad]');
ylabel('Values');
title('Trigonometric Identity');

legend('sin','cos','sin^2 + cos^2'); grid on;

axis([0 2*pi -2 2])

