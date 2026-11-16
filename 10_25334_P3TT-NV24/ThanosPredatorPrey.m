%% Thanos Predator-Prey Model
% Euler's method for Predator Prey
% x(t) = Prey Population
% y(t) = Predator Population
% dx/dt=ax-bxy=f(x,y)
% dy/dt=cxy-dy=g(x,y)
% x(0) = x0 Intial Prey Population
% y(0) = y0 Initial Predator Population


%% Model Parameters
a = 1; % Prey Birth Rate Coefficient
b = .03; % Prey Death Rate Coefficient
c = .01; % Predator Birth Rate Coefficient
d = .4; % Predator Death Rate Coefficient

%% Inital Conditions
x0 = 30; % Intial Prey Population
y0 = 15; % Initial Predator Population

%% Model RHS Equations
f=@(x1,y1) a*x1-b*x1*y1;
g=@(x1,y1) c*x1*y1-d*y1;

%% Numerical Parameters
dt = .01; % Time Step Size
N = 10000; % Number of Time Steps
T = N*dt; % Total Simulation Time 

%% Initalize Solution Vectors 
x=zeros(N+1,1); % Prey Population
y=zeros(N+1,1); % Predator Population 
x(1)=x0;
y(1)=y0;

%% Euler's Method
for i=1:N
    x(i+1)=x(i)+dt*f(x(i),y(i));
    y(i+1)=y(i)+dt*g(x(i),y(i));
end

%% Graphing
figure
hold on
t=linspace(0,T,N+1);
plot(t,x)
plot(t,y)
hold off
title('Predator Prey Model')
xlabel('Time (Years)')
ylabel('Population (Thousands)')
legend({'x(t)','y(t)'},'Location','Southeast')

figure
hold on
plot(x,y)
hold off
title('Predator Prey Model Phase Plane')
xlabel('x(t))')
ylabel('y(t)')
%legend({'x(t)','y(t)'},'Location','Southeast')