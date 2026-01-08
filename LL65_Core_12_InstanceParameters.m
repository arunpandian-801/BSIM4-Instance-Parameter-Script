# To be used for 1.2 V Core Mosfet. Both N and P Mosfets

# Defining Parameters
SCREF = 2e-6;	# 2 um. ";" used to suppress printing it in console
SC = 150e-9;	# 150 nm for perpendicular to well ?? (Not sure about this)
NF = 1;			# Default no of fingers is 1
W = 2e-6;		# Minimum Width 80 nm
L = 130e-9;		# Minimum Length 60 nm
SA = 160e-9;	# (No idea what this is either)
SB = 160e-9;	# (No idea what this is either)

# Collecting Input Parameters
W = input("Enter width, W (in m): ")
L = input("Enter Length, L (in m): ")
NF = input("Enter No of Fingers, N: ")

# If NF>1, then Width for each finger is W/NF.
if (NF > 1)
	W = W/NF;
endif

# Computing SD
if (NF > 1)
	SD = 200e-9;		# separtion of Gate poly when there are more fingers is 200 nm.
else
	SD = 0;
endif

# Computing AD, AS, PD, PS
if (rem(NF,2) == 0)		# If NF is even
	PS = 2*(SA+W) + 2*(SD+W) * (NF/2-1) + 2*(SB+W);
	PD = (SD+W)*NF;
	AS = SA*W + SD*W*(NF/2-1) + SB*W;
	AD = SD*W*NF/2;
else					# If NF is odd
	PS = 2*(SA+W) + (SD+W)*(NF-1);
	PD = 2*(SB+W) + (SD+W)*(NF-1);
	AS = SA*W + SD*W*(NF-1)/2;
	AD = SB*W + SD*W*(NF-1)/2;
endif

# Computing SCA
SCA = (SCREF^2/W)*(1/SC - 1/(SC+W));

# Computing SCB
SCB = ((SCREF/10)*SC*exp(-10*SC/SCREF) + (SCREF^2/100)*exp(-10*SC/SCREF) - (SCREF/10)*(SC+W)*exp(-10*(SC+W)/SCREF) - (SCREF^2/100)*exp(-10*(SC+W)/SCREF))/(W*SCREF);

# Computing SCC
SCC = ((SCREF/20)*SC*exp(-20*SC/SCREF) + (SCREF^2/400)*exp(-20*SC/SCREF) - (SCREF/20)*(SC+W)*exp(-20*(SC+W)/SCREF) - (SCREF^2/400)*exp(-20*(SC+W)/SCREF))/(W*SCREF);

# Correcting the Width as W*NF.
if (NF > 1)
	W = W*NF;
endif

# Checking for correctness till now
disp("SD = "), disp(SD)
disp("PD = "), disp(PD)
disp("PS = "), disp(PS)
disp("AD = "), disp(AD)
disp("AS = "), disp(AS)
disp("SCA = "), disp(SCA)
disp("SCB = "), disp(SCB)
disp("SCC = "), disp(SCC)
disp("W = "), disp(W)