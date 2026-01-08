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

# Computing SD
if (NF > 1)
	SD = 200e-9;	# separtion of Gate poly when there are more fingers is 200 nm.
else
	SD = 0;

# Computing AD, AS
