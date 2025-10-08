% Specify the path to your CSV file
file_path = 'D:\Elavenil\study materials\project\nt.csv';

% Read the entire CSV file using readtable
whole_data = readtable(file_path);

% Identify the column indices for elements and energy
element_col_index = find(contains(whole_data.Properties.VariableNames, 'Var2'), 1);
energy_col_index = find(contains(whole_data.Properties.VariableNames, 'Var4'), 1);

% Extract relevant columns for copper, silicon, and molybdenum
copper_energy = whole_data.Var4(ismember(whole_data{:, element_col_index}, 'copper'));
silicon_energy = whole_data.Var4(ismember(whole_data{:, element_col_index}, 'silicon'));
molybdenum_energy = whole_data.Var4(ismember(whole_data{:, element_col_index}, 'molybdenum'));

% Display the range of X-ray absorption energy for each element
fprintf('Copper X-ray absorption energy range: [%f, %f]\n', min(copper_energy), max(copper_energy));
fprintf('Silicon X-ray absorption energy range: [%f, %f]\n', min(silicon_energy), max(silicon_energy));
fprintf('Molybdenum X-ray absorption energy range: [%f, %f]\n', min(molybdenum_energy), max(molybdenum_energy));
