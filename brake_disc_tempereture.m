brake= fopen("brake_disc_data.txt","r")
fgetl(brake)
data=fscanf(brake,"%f %f %f", [3,inf])
fclose(brake)
data=data'

time=data(:,1);
pressure_bar= data(:,2);
disc_temperature= data(:,3);

max_temperature= max(disc_temperature)
fprintf("The max disc temperature is: %f", max_temperature)
max_pressure= max(pressure_bar)
fprintf("The max pressure is: %f bars", max_pressure)
high_pressure= sum(pressure_bar>60.0)
high_temperature= sum(disc_temperature>250.0)
temp_diff= disc_temperature(end)-disc_temperature(1)
fprintf("Clear temp diff is: %f\n celcius", temp_diff)
if max_temperature>300.0
    fprintf("CRITICAL HEAT, FADING RISK!!")
else
    fprintf("GOOD HEAT LEVEL FOR BRAKES")
end

plot(time,disc_temperature,"r-o")
grid on
xlabel("TIME(s)")
ylabel("DISC TEMPERATURE(C)")
title("TIME-DISC TEMPERATURE PLOT FOR BRAKES")
legend("Disc Temperature")