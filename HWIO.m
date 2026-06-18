% Ex 1

clear
fname = 'EGR115_Grades.xlsx';
sname = 'Quiz#3';

grade = readmatrix(fname, 'Sheet', sname, 'Range', 'A2:B29');

figure(1),
plot(grade(:,2));
ylim([0 100]);

class_avg = mean(grade(:,2));
disp(class_avg)


% Ex 2

atm_std = readmatrix('./Standard_Atm.txt');
alt = atm_std(:,1);
den = atm_std(:,2);
temp_degF = atm_std(:,3);

figure(2)
plot(alt, den);
grid on
xlabel('Altitude (ft)');
ylabel('Density (slugs/ft^3)');

figure(3)
plot(alt,temp_degF), grid on
xlabel('Altitude [ft]')
ylabel('Air Temp [^oF]');

%-------------------------------
% Density Ratio

r = den / (den(1));
figure(4)
plot(alt,r)
grid on
xlabel('Altitude [ft]')
ylabel('Air Density Ratio')


% Ex 3

atm_std = [atm_std, r]; 
writematrix(atm_std, './ATM_Data.xls','Sheet', 'ATM_Ratio','Range', 'A2');

head = ["ALT [ft]", "Density [slug/ft^3]","Temp [degF]", "Density Ratio"];
writematrix(head, './ATM_Data.xls','Sheet', 'ATM_Ratio','Range', 'A1');

% Ex 4

atm_short = round(atm_std, 4);
writematrix(atm_short,'./ATM_Data_csv.csv', 'Delimiter','tab');