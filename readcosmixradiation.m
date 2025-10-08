Img = fopen('test_calibration_Am241.dat','rb');
data = fread(Img, 'uint64'); % Use 'Img' instead of 'img' for consistency
tpxdata = []; % Initialize an empty list to store processed data
sumtot = zeros(256, 256);
% Separate a big file into small multiple files
for n = 1:4
n1 = 1000000 * (n - 1) + 1;
n2 = min(1000000 * n, numel(data)); % Fix: Ensure n2 does not exceed the size of 'data'
for idx = n1:n2
e = data(idx);
% Extract the header value by shifting right 60 bits
header = bitshift(e, -60);
% Check if the header is equal to 0xA or 0xB
if header == hex2dec('A') || header == hex2dec('B')
% Extract dcol by masking and shifting
10
dcol = bitshift(bitand(e, uint64(hex2dec('0FE0000000000000'))), -52);
% Extract spix by masking and shifting
spix = bitshift(bitand(e, uint64(hex2dec('001F800000000000'))), -45);
% Extract pix by masking and shifting
pix = bitshift(bitand(e, uint64(hex2dec('0000700000000000'))), -44);
% Calculate column of pixel
col = dcol + bitshift(pix, -2);
% Calculate row of pixel
row = spix + bitand(pix, uint64(hex2dec('3')));
% Extract tot by masking and shifting
tot = bitshift(bitand(e, uint64(hex2dec('03FF00000'))), -20);
% Extract toa by masking and shifting
toa = bitshift(bitand(e, uint64(hex2dec('0FFFC0000000'))), -30);
% Extract ftoa by masking
ftoa = bitand(e, uint64(hex2dec('0F')));
if (col ~= 91 && row ~= 123) && (col ~= 80 && row ~= 225) && (col ~= 103 && row ~= 192) ...
&& (col ~= 148 && row ~= 147) && (col ~= 148 && row ~= 145) && (col ~= 102 && row ~= 193)
tpxdata = [tpxdata; col, row, tot, toa, ftoa];
sumtot(col + 1, row + 1) = sumtot(col + 1, row + 1) + tot;
end
end
end
end
imwrite(uint8(sumtot), sprintf('totimage%d.png', n));
sumtot = zeros(256, 256);
fclose(Img);