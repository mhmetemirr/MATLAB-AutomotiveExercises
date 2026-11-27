rpm_data = [0, 1000, 2000, 3000, 4000, 5000, 6000, 8000, 10000, 12000];
torque_data = [320, 320, 320, 320, 315, 255, 212, 159, 127, 106];

intermediate_value_4500= interp1(rpm_data,torque_data,4500:100:7250,"linear")
fprintf("4500 RPM BETWEEN 7250 TORQUE VALUES: %.2f Nm\n",intermediate_value_4500)

intermediate_value_torque_12000= interp1(rpm_data,torque_data,0:100:12000,"pchip");
torque_smooth= intermediate_value_torque_12000;

rpm_smooth=0:100:12000


power= torque_smooth.*rpm_smooth/9549.0
figure
yyaxis left
plot(rpm_data, torque_data, "ko")
hold on
plot(rpm_smooth, torque_smooth, "b-")
ylabel("Torque Values(Nm)")
grid on
yyaxis right
plot(rpm_smooth,power,"r-")
ylabel("power(kW)")
xlabel("RPM")
title("EV MOTOR TORQUE & POWER MAP")
legend("Measured Torque", "Interpolated Torque", "Power")
