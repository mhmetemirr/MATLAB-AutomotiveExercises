telemetry;

speed_ms=speed/3.6
acceleration= gradient(speed_ms,time)
g_force= acceleration/9.81
max_accel=max(acceleration)
min_accel=min(acceleration)
fprintf("Maximum Acceleration %f m/s^2\n",max_accel)
fprintf("Minimum Acceleration %f m/s^2\n",min_accel)
figure
subplot(2,1,1)

plot(time,acceleration,"r-","LineWidth",4.5)
grid on
title("ACCELERATION-TIME PLOT")
yline(0, "--k")
xlabel("TIME")
ylabel("ACCELERATION")
hold on
subplot(2,1,2)
plot(time,g_force,"b-","LineWidth",4.5)
yline(0, "--k")
title("TIME-G FORCE PLOT")
grid on
xlabel("TIME")
ylabel("G FORCE")


