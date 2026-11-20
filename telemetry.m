data_telemetry= fopen("telemetry_data.txt","r")
fgetl(data_telemetry)
data= fscanf(data_telemetry,"%f %f %f %f %f", [5,inf]);
fclose(data_telemetry);
data=data';

time= data(:,1);
speed= data(:,2);
fuel= data(:,3);
brake_pressure= data(:,4);
disc_temperature= data(:,5);

advantage_fuel=mean(fuel)
advantage_speed= mean(speed)
max_speed= max(speed)
max_disc_pressure= max(brake_pressure)
max_temperature= max(disc_temperature)
high_speed= sum(speed>100.0)
high_pressure= sum(brake_pressure>60.0)
high_temperature= sum(disc_temperature>250.0)

temperature_diff= disc_temperature(end)-disc_temperature(1)

if max_temperature>300.0
    fprintf("CRITICAL LEVEL TEMPERATURE!!!!", max_temperature)
end
 
subplot(2, 1, 1)
plot(time, speed, "r-", time, fuel, "b-")
grid on
title("TIME - SPEED & FUEL")
xlabel("TIME (s)")
ylabel("SPEED / FUEL")

subplot(2, 1, 2)
plot(time, disc_temperature, "k-o")
grid on
title("TIME - DISC TEMPERATURE")
xlabel("TIME (s)")
ylabel("TEMPERATURE (C)")
analysis_data= fopen("analysis_report.txt","w")
  fprintf(analysis_data,"AVERAGE FUEL: %2.f L/h \n", advantage_fuel)
   fprintf(analysis_data,"AVERAGE SPEED: %2.f KM/h \n", advantage_speed)
   fprintf(analysis_data,"MAXIMUM BRAKE DISC PRESSURE: %2.f bars\n", max_disc_pressure)
   fprintf(analysis_data,"MAXIMUM SPEED: %2.f KM/h \n", max_speed)
   fprintf(analysis_data,"MAXIMUM TEMPERATURE: %2.f C \n", max_temperature)
   if max_temperature>300.0
       fprintf(analysis_data,"UYARI: CRITICAL LEVEL TEMPERATURE (%.2f C)!\n", max_temperature)
   end
   fprintf(analysis_data,"CLEARANCE TEMPERATURE DIFF: %2.f C \n",temperature_diff)
   fclose(analysis_data)
