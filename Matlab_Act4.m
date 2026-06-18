% Class Activity 4 

% Ex 1

% score = input("Enter your grade ");

if score >= 90
grade = 'A';
elseif score >= 80
grade = 'B';
elseif score >= 70
grade = 'C';
elseif score >= 60
grade = 'D';
else
grade = 'F';
end

% Ex 2

score = input("Enter your grade ");

if score >= 90
    grade = 'A';
elseif score >= 80
    grade = 'B';
elseif score >= 70
    grade = 'C';
elseif score >= 60
    grade = 'D';
else
    grade = 'F';
end

disp(grade)

% ex 3

temp = -10;

if temp < 0
    disp("freezing")
elseif temp < 15
    disp("cold")
elseif temp < 28
    disp("comfortable")
else
    disp("hot")
end

% ex 4 

n = 1000;

if n > 0
    disp("Positive")
elseif n < 0
    disp("Negative")
else
    disp("Zero")
end

% ex 5

n = 4;
if n == 0
    disp("Zero")
elseif mod(n,2) == 0 
    disp("Even")
else
    disp("Odd")
end

% ex 6

light = "red";

if strcmp(light,"red")
    disp("Stop")
elseif strcmp(light,"yellow")
    disp("slow")
else
    disp("go")
end

% ex 7

x = 15;

if x > 10 && x < 20
    disp("In Range (10-20)")
elseif x > 10 && x < 30
    disp("In Range (10-30)")
else
    disp("Out of range")
end