%% Çip Anten Tasarımı – Inverted-F Coplanar Antenna (IFCA), 2.4 GHz
% EEM 403 Bitirme Projesi – İzmir Bakırçay Üniversitesi
% Kaan Kırmızı – Danışman: Dr. Öğr. Üyesi Cihat Şeker
% Gereksinim: MATLAB + Antenna Toolbox
% Not: Aşağıdaki boyutlar SADEA optimizasyonu sonrası elde edilen değerlerdir.

%% Antenna Properties
antennaObject = design(invertedFcoplanar, 2400*1e6);
antennaObject.RadiatorArmWidth = 0.0024854;
antennaObject.FeederArmWidth = 0.002412;
antennaObject.ShortingArmWidth = 0.0011335;
antennaObject.LengthToOpenEnd = 0.021705;
antennaObject.LengthToShortEnd = 0.0057386;
antennaObject.Height = 0.006651;
antennaObject.GroundPlaneLength = 0.063094;
antennaObject.GroundPlaneWidth = 0.089452;
antennaObject.Conductor.Name = 'Copper';
antennaObject.Conductor.Conductivity = 5.96*1e7;
antennaObject.Conductor.Thickness = 3.556e-05;

% Antenin altına örnek bir PCB (FR4) eklemek için:
pcbAnt = pcbStack(antennaObject);
pcbAnt.BoardThickness = 1e-3;
d1 = dielectric('FR4');
d1.EpsilonR = 4.5;
d1.Thickness = 1e-3;
pcbAnt.Layers{2} = d1;
pcbAnt.BoardShape = antenna.Rectangle('Length', antennaObject.GroundPlaneLength, ...
    'Width', antennaObject.GroundPlaneWidth + 2*antennaObject.Height, ...
    'Center', [0 antennaObject.Height]);
show(pcbAnt)

%% Antenna Analysis
% Define plot frequency
plotFrequency = 2450*1e6;
% Define frequency range
freqRange = (2160:24:2640)*1e6;
% Reference Impedance
refImpedance = 50;

% Impedance
figure;
impedance(antennaObject, freqRange)

% S-parameter
figure;
s = sparameters(antennaObject, freqRange, refImpedance);
rfplot(s)

% 3D pattern
figure;
pattern(antennaObject, plotFrequency)

% Azimuth
figure;
patternAzimuth(antennaObject, plotFrequency, 0, 'Azimuth', 0:5:360)

% Elevation
figure;
patternElevation(antennaObject, plotFrequency, 0, 'Elevation', 0:5:360)

% Current distribution
figure;
current(antennaObject, plotFrequency)
