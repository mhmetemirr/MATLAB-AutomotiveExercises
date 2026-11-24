telemetry;

speed_s= speed/3.6

total_distance=trapz(time,speed_s)
cumulative_distance= cumtrapz(time,speed_s)

fprintf("Total road is %.2f meter (%.2f\n)km", total_distance,total_distance/1000.0)
figure
plot(time,cumulative_distance,"r-","LineWidth",3.5)
grid on
title("TIME-CUMULATIVE DISTANCE PLOT")
xlabel("TIME (SECOND)")
ylabel("CUMULATIVE DISTANCE(METER)")


