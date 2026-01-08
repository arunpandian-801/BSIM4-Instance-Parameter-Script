# About this script
<p>This works because the 65nm CMOS PDK uses global BSIM4 model, i.e. no binning.</p>
For those who don't know what's that, it (binning) is used to cover large range of geometric dimensions of MOSFET (width, W and Length, L). So, the appropriate model is used for the appropriate Dimension range.
<p></p>
But since that is not the case for the pdk in my possession, it uses just single formulas for all BSIM4 instance parameters (such as AD, AS, PD, PS, SCA, SCB, SCC) and hence it is easy to write a script that computes all that and outputs an INSTANCE Line in SPICE syntax (NGSPICE to be precise).