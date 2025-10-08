filepath='B4_h1_Spectrum.csv';
data=readtable(filepath);
disp(data);
numHeaderLines=7;
dataArray=csvread(filepath,numHeaderLines,0);
plot(dataArray(:,1)+dataArray(:,2)+dataArray(:,3)+dataArray(:,4)+dataArray(:,5));
title('B4Gammaspectrum');
xlabel('energy(keV)');
ylabel('Intensity');
grid on;


% Specify the path to your CSV file
path = 'D:\Elavenil\study materials\project\ntpixel.csv';

% Read the entire CSV file using readtable
file = readtable(path);

% Initialize result as an empty matrix
result = [];

%  seperate columns 1, 2, and 3
combine = unique(file(:, 1:3), 'rows');
for i = 1:size(combine, 1)
    % Find rows with the current combination
    ToCombineData = ismember(file(:, 1:3), combine(i, :), 'rows');
    
    % Sum the values in the fourth column
    sumenergy = sum(file(ToCombineData, 4));
    
    % Append the result for the current combination
    new_matrix = [result; combine(i, :), sumenergy];
end

% Extract relevant columns
event_id = new_matrix.Var1;
row = new_matrix.Var2;
column = new_matrix.Var3;
energy = new_matrix.Var4;

% Initialize arrays for each quadrant
q1 = [];
q2 = [];
q3= [];
q4= [];

% combine energy values for each quadrant
for i = 1:length(event_id)
    if row(i) <= 16 && column(i) <= 16
        q1 = [q1; energy(i)+1];
    elseif row(i) <= 16 && column(i) > 16
        q2 = [q2; energy(i)+1];
    elseif row(i) > 16 && column(i) <= 16
        q3 = [q3; energy(i)+1];
    else
        q4 = [q4; energy(i)+1];
    end
end

% Set energy thresholds 
threshold = 0.5; 

% Plot histograms for each quadrant
figure;

subplot(2, 2, 1);
histogram(q1, 2048);
title('Quad 1');

subplot(2, 2, 2);
histogram(q2, 2048);
title('Quad 2');

subplot(2, 2, 3);
histogram(q3, 2048);
title('Quad 3');

subplot(2, 2, 4);
histogram(q4, 2048);
title('Quad 4');

% Create a single 32x32 image for all four quadrants
image = zeros(32, 32);

for i = 1:length(event_id)
    if energy(i) >= threshold
        % Determine pixel coordinates for each quadrant
        if row(i) > 0 && row(i) <= 32 && column(i) > 0 && column(i) <= 32
            % Quadrant 1
            image(row(i), column(i)) = image(row(i), column(i)) + 1;
        elseif row(i) <= 32 && column(i) > 32
            % Quadrant 2
            if (row(i) > 0 && row(i) <= 32) && (column(i) - 32 > 0 && column(i) - 32 <= 32)
                image(row(i), column(i) - 32) = image(row(i), column(i) - 32) + 1;
            end
        elseif row(i) > 32 && column(i) <= 32
            % Quadrant 3
            if (row(i) - 32 > 0 && row(i) - 32 <= 32) && (column(i) > 0 && column(i) <= 32)
               image(row(i) - 32, column(i)) = image(row(i) - 32, column(i)) + 1;
            end
        else
            % Quadrant 4
            if (row(i) - 32 > 0 && row(i) - 32 <= 32) && (column(i) - 32 > 0 && column(i) - 32 <= 32)
                image(row(i) - 32, column(i) - 32) = image(row(i) - 32, column(i) - 32) + 1;
            end
        end
    end
end

% Display the combined image using imagesc
figure;
imagesc(image);
colormap(parula);
title('Energy spectrum');
