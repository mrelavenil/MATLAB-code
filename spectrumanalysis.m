file = fopen('test_calibration_Am241.dat', 'r');
headerLines ={};
while true
    line = fgetl(file);
    if line == -1
        break;
    end
    headerLines{end+1}=line;

end
fclose(file);

energies = str2double(headerLines(17:2064));

x1 = 240:255;
y1 = energies(x1);
f1 = fit(x1.',y1.','gauss1');



x2 = 1040:1070;
y2 = energies(x2);
f2 = fit(x2.',y2.','gauss1');

figure;
plot(energies);
hold on;
xlabel('Channel Number');
ylabel('Counts');
title('Am-241 Gamma Spectrum');

plot(f1);
plot(f2);
xlabel('Channel Number');
ylabel('Counts');
hold off;

figure;
plot(f1);
xlabel('Channel Number');
ylabel('Counts');
title('peak1 of Am241 spectrum');
figure;
plot(f2);
xlabel('Channel Number');
ylabel('Counts');
title('peak2 of Am241 spectrum');

calibrationCurve(f1,f2);

% calibration curve
function curve = calibrationCurve(f1,f2)
C1 = f1.b1;
C2 = f2.b1;
k=(59.54-13.8)/(C2-C1);
channel = 1:2500;
energy = k*channel;
figure;
plot(channel,energy);
xlabel('Channel Number');
ylabel('Energy(keV)');
end

