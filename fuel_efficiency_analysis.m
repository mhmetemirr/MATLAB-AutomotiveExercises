telemetry;

fuel_ls= fuel/3600.0
speed_ms=speed/3.6
total_fuel= trapz(time,fuel_ls)
total_distance_km= trapz(time,speed_ms)/1000

avg_consumption= (total_fuel/total_distance_km)*100
cumulative_distance_km = cumtrapz(time, speed_ms) / 1000
fprintf("Total fuel spending %.4f L, Average fuel consumption is %.4f\n",total_fuel,avg_consumption)

high_fuel= fuel>15
figure 
yyaxis left
plot(time,fuel,"r-","LineWidth",4.5)
ylabel("Fuel(L/h)")
grid on
hold on
plot(time(high_fuel),fuel(high_fuel),"k*","MarkerSize",8)
yyaxis right
plot(time,cumulative_distance_km,"b-","LineWidth",4.5)
ylabel("Cumulative Distance(KM)")
xlabel("Time(s)")



legend("Fuel Flow","High Fuel Points","Cumulative Distance")