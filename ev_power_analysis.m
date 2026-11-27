clear all
close all
clc

data= readtable("ev_drive_cycle.csv");

time_s= data.Time_s;
speed_kmh= data.Speed_kmh;
voltage_v=data.Voltage_V;
current_a= data.Current_A;
batterytemp_c= data.BatteryTemp_C;

instant_power= (voltage_v.*current_a)/1000.0


cumulative_ev_power= trapz(time_s,instant_power)/3600.0
max_ev_power= max(instant_power)
max_regenerative_braking_power= min(instant_power)
high_temp= batterytemp_c>40.0;
fprintf("Max EV power %.2f kW\n", max_ev_power)
fprintf("Max Regenerative Braking Power %.2f kW\n", max_regenerative_braking_power)
figure 
plot(time_s,instant_power,"r-","LineWidth",3.5)
hold on
grid on
plot(time_s(high_temp),instant_power(high_temp),"b*","MarkerSize",8)
xlabel("Time(s)")
ylabel("EV Power(Kw)")
title("TIME-EV POWER PLOT")
yline(0,"k--")
xline(0,"k--")
legend("EV power","High Temp Points")


