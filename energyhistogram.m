bins=128;
limCoeff=2;
limQ1=limcoeff*(max(dataQ1WithoutZeros(:,4))-min(dataQ1WithoutZeros(:,4)))/bins;
limQ2=limcoeff*(max(dataQ1WithoutZeros(:,4))-min(dataQ1WithoutZeros(:,4)))/bins;
limQ3=limcoeff*(max(dataQ1WithoutZeros(:,4))-min(dataQ1WithoutZeros(:,4)))/bins;
limQ4=limcoeff*(max(dataQ1WithoutZeros(:,4))-min(dataQ1WithoutZeros(:,4)))/bins;

dataQ1WithoutZeros=dataQ1WithoutZeros(dataQ1WithoutZeros(:,4)>limQ1,:);
dataQ2WithoutZeros=dataQ2WithoutZeros(dataQ1WithoutZeros(:,4)>limQ2,:);
dataQ3WithoutZeros=dataQ3WithoutZeros(dataQ1WithoutZeros(:,4)>limQ3,:);
dataQ4WithoutZeros=dataQ4WithoutZeros(dataQ1WithoutZeros(:,4)>limQ4,:);

[histQ1,edgeQ1] = histogram(dataQ1WithoutZeros(:,4),bins);
[histQ2,edgeQ2] = histogram(dataQ2WithoutZeros(:,4),bins);
[histQ3,edgeQ3] = histogram(dataQ3WithoutZeros(:,4),bins);
[histQ4,edgeQ4] = histogram(dataQ4WithoutZeros(:,4),bins);

figure;
bar(edgeQ1,histQ1,'histogram');
title('Q1');

figure;
bar(edgeQ2,histQ2,'histogram');
title('Q2');

figure;
bar(edgeQ3,histQ3,'histogram');
title('Q3');

figure;
bar(edgeQ4,histQ4,'histogram');
title('Q4');