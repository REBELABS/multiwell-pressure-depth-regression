
with(plots);
with(plottools);
with(ExcelTools);
with(LinearAlgebra);
with(Statistics);
NULL;
NULL;
well1_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 1, "B1");
well2_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 2, "B1");
well3_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 3, "B1");
well4_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 4, "B1");
well5_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 5, "B1");
well6_fs := Import("C:/Users/user/Desktop/Consultancy/MssOla/model1.xlsx", 6, "B1");
NULL;
NULL;
NULL;
NULL;
n1 := RowDimension(well1_fs);
d1 := well1_fs(2 .. n1, 1);
p1 := well1_fs(2 .. n1, 2);
rc1 := well1_fs(2 .. n1, 4);
NULL;
NULL;
NULL;
n2 := RowDimension(well2_fs);
d2 := well2_fs(2 .. n2, 1);
p2 := well2_fs(2 .. n2, 2);
rc2 := well2_fs(2 .. n2, 4);
NULL;
NULL;
n3 := RowDimension(well3_fs);
d3 := well3_fs(2 .. n3, 1);
p3 := well3_fs(2 .. n3, 2);rc3 := well3_fs(2 .. n3, 4);
NULL;
NULL;
n4 := RowDimension(well4_fs);
d4 := well4_fs(2 .. n4, 1);
p4 := well4_fs(2 .. n4, 2);
rc4 := well4_fs(2 .. n4, 4);
NULL;
NULL;
n5 := RowDimension(well5_fs);
d5 := well5_fs(2 .. n5, 1);
p5 := well5_fs(2 .. n5, 2);
rc5 := well5_fs(2 .. n5, 4);
NULL;
NULL;
n6 := RowDimension(well6_fs);
d6 := well6_fs(2 .. n6, 1);
p6 := well6_fs(2 .. n6, 2);
rc6 := well6_fs(2 .. n6, 4);
NULL;
NULL;
NULL;
nrc1 := add(rc1[i], i = 1 .. Dimension(rc1));
nnrc1 := Dimension(rc1) - nrc1;
NULL;
nrc2 := add(rc2[i], i = 1 .. Dimension(rc2));
nnrc2 := Dimension(rc2) - nrc2;
NULL;
nrc3 := add(rc3[i], i = 1 .. Dimension(rc3));
nnrc3 := Dimension(rc3) - nrc3;
NULL;
nrc4 := add(rc4[i], i = 1 .. Dimension(rc4));
nnrc4 := Dimension(rc4) - nrc4;
NULL;
nrc5 := add(rc5[i], i = 1 .. Dimension(rc5));
nnrc5 := Dimension(rc5) - nrc5;
NULL;
nrc6 := add(rc6[i], i = 1 .. Dimension(rc6));
nnrc6 := Dimension(rc6) - nrc6;
NULL;
NULL;
r_index1 := select(i -> rc1[i] = 1, [$ (1 .. Dimension(rc1))]);
r_index2 := select(i -> rc2[i] = 1, [$ (1 .. Dimension(rc2))]);
r_index3 := select(i -> rc3[i] = 1, [$ (1 .. Dimension(rc3))]);
r_index4 := select(i -> rc4[i] = 1, [$ (1 .. Dimension(rc4))]);
r_index5 := select(i -> rc5[i] = 1, [$ (1 .. Dimension(rc5))]);
r_index6 := select(i -> rc6[i] = 1, [$ (1 .. Dimension(rc6))]);

NULL;
Nall := nrc1 + nrc2 + nrc3 + nrc4 + nrc5 + nrc6;
NULL;
NULL;
Dall := Vector([seq(d1[i], i = r_index1), seq(d2[i], i = r_index2), seq(d3[i], i = r_index3), seq(d4[i], i = r_index4), seq(d5[i], i = r_index5), seq(d6[i], i = r_index6)]);
Pall := Vector([seq(p1[i], i = r_index1), seq(p2[i], i = r_index2), seq(p3[i], i = r_index3), seq(p4[i], i = r_index4), seq(p5[i], i = r_index5), seq(p6[i], i = r_index6)]);
NULL;
NULL;
Dref_all := Mean(Dall);
NULL;NULL;
NULL;
dc_all := Vector([seq(Dall[i] - Dref_all, i = 1 .. Dimension(Dall))]);
type(dc_all, Vector);
NULL;
;
w2_all := Vector([seq(0, i = 1 .. nrc1), seq(1, i = 1 .. nrc2), seq(0, i = 1 .. nrc3), seq(0, i = 1 .. nrc4), seq(0, i = 1 .. nrc5), seq(0, i = 1 .. nrc6)]);
w3_all := Vector([seq(0, i = 1 .. nrc1), seq(0, i = 1 .. nrc2), seq(1, i = 1 .. nrc3), seq(0, i = 1 .. nrc4), seq(0, i = 1 .. nrc5), seq(0, i = 1 .. nrc6)]);
w4_all := Vector([seq(0, i = 1 .. nrc1), seq(0, i = 1 .. nrc2), seq(0, i = 1 .. nrc3), seq(1, i = 1 .. nrc4), seq(0, i = 1 .. nrc5), seq(0, i = 1 .. nrc6)]);
w5_all := Vector([seq(0, i = 1 .. nrc1), seq(0, i = 1 .. nrc2), seq(0, i = 1 .. nrc3), seq(0, i = 1 .. nrc4), seq(1, i = 1 .. nrc5), seq(0, i = 1 .. nrc6)]);
w6_all := Vector([seq(0, i = 1 .. nrc1), seq(0, i = 1 .. nrc2), seq(0, i = 1 .. nrc3), seq(0, i = 1 .. nrc4), seq(0, i = 1 .. nrc5), seq(1, i = 1 .. nrc6)]);
NULL;
NULL;# 
;
x_ind := <dc_all | w2_all | w3_all | w4_all | w5_all | w6_all>;
NULL;
NULL;
fit_base := LinearFit([1, d], dc_all, Pall, d, summarize = embed);
# Model:
# 4431.5664 + 0.33147844*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4431.57;
# 0.685133;
# 6468.19;
# 0.;
# Parameter 2
# 0.331478;
# 0.00116571;
# 284.358;
# 0.;
# R-squared:
# 0.999580;
# Adjusted R-squared:
# 0.999567;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 574.554;
# 16.8986;
# 4.11080;
# 34;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -7.10537;
# -3.46677;
# -1.71562;
# 3.92325;
# 5.55520;
NULL;
NULL;
NULL;
NULL;
fit_refpress := LinearFit([1, d, w2, w3, w4, w5, w6], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 4438.2707 + 0.34142767*d - 13.711152*w2 - 19.044905*w3 + 1.2830552*w4 - 2.1807042*w5 - 9.9660822*w6;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4438.27;
# 6.26620;
# 708.288;
# 0.;
# Parameter 2
# 0.341428;
# 0.00695902;
# 49.0626;
# 0.;
# Parameter 3
# -13.7112;
# 9.02385;
# -1.51943;
# 0.139482;
# Parameter 4
# -19.0449;
# 10.0196;
# -1.90077;
# 0.0673129;
# Parameter 5
# 1.28306;
# 4.15976;
# 0.308444;
# 0.759949;
# Parameter 6
# -2.18070;
# 5.51814;
# -0.395188;
# 0.695596;
# Parameter 7
# -9.96608;
# 11.2403;
# -0.886642;
# 0.382566;
# R-squared:
# 0.999986;
# Adjusted R-squared:
# 0.999983;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 18.7466;
# 0.646436;
# 0.804012;
# 29;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.46550;
# -0.462992;
# 0.0310575;
# 0.300993;
# 3.00083;
NULL;
NULL;
NULL;
fit_wellgrad := LinearFit([1, d, w2, w3, w4, w5, w6, d*w2, d*w3, d*w4, d*w5, d*w6], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 4430.5555 + 0.33285057*d - 20.171661*w2 - 15.667310*w3 - 8.3471050*w4 + 3.9897198*w5 + 8.5108384*w6 + 0.044376056*d*w2 + 0.016637330*d*w3 - 0.048287596*d*w4 - 0.0055011759*d*w5 - 0.0064850171*d*w6;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4430.56;
# 8.49358;
# 521.636;
# 0.;
# Parameter 2
# 0.332851;
# 0.00943891;
# 35.2636;
# 0.;
# Parameter 3
# -20.1717;
# 9.45346;
# -2.13378;
# 0.0432820;
# Parameter 4
# -15.6673;
# 39.1239;
# -0.400454;
# 0.692365;
# Parameter 5
# -8.34710;
# 11.2738;
# -0.740399;
# 0.466240;
# Parameter 6
# 3.98972;
# 8.93146;
# 0.446704;
# 0.659094;
# Parameter 7
# 8.51084;
# 11.8393;
# 0.718861;
# 0.479168;
# Parameter 8
# 0.0443761;
# 0.0140946;
# 3.14845;
# 0.00434994;
# Parameter 9
# 0.0166373;
# 0.0715878;
# 0.232404;
# 0.818194;
# Parameter 10
# -0.0482876;
# 0.0260576;
# -1.85311;
# 0.0762018;
# Parameter 11
# -0.00550118;
# 0.0267196;
# -0.205885;
# 0.838617;
# Parameter 12
# -0.00648502;
# 0.0149069;
# -0.435034;
# 0.667425;
# R-squared:
# 0.999993;
# Adjusted R-squared:
# 0.999989;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 10.2165;
# 0.425687;
# 0.652447;
# 24;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.13957;
# -0.358554;
# 0.0278116;
# 0.281889;
# 1.79396;
NULL;

NULL;
fit_w2slope := LinearFit([1, d, w2, w3, w4, w5, w6, d*w2], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 4425.0496 + 0.32672957*d - 14.665732*w2 + 2.0861157*w3 + 10.020874*w4 + 9.4276365*w5 + 13.756679*w6 + 0.050497051*d*w2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4425.05;
# 5.98756;
# 739.041;
# 0.;
# Parameter 2
# 0.326730;
# 0.00665157;
# 49.1207;
# 0.;
# Parameter 3
# -14.6657;
# 7.26597;
# -2.01841;
# 0.0532195;
# Parameter 4
# 2.08612;
# 9.57278;
# 0.217922;
# 0.829071;
# Parameter 5
# 10.0209;
# 3.96967;
# 2.52436;
# 0.0175400;
# Parameter 6
# 9.42764;
# 5.26823;
# 1.78953;
# 0.0843527;
# Parameter 7
# 13.7567;
# 10.7413;
# 1.28072;
# 0.210798;
# Parameter 8
# 0.0504971;
# 0.0123290;
# 4.09581;
# 0.000324840;
# R-squared:
# 0.999991;
# Adjusted R-squared:
# 0.999989;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 11.7230;
# 0.418679;
# 0.647054;
# 28;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.03173;
# -0.367276;
# 0.0954485;
# 0.357125;
# 1.79396;
NULL;
C.1: ;NULL;
Std_c1 := LinearFit([1, d, w2, w3, w4, w5, w6, d*w2], x_ind, Pall, [d, w2, w3, w4, w5, w6], output = internallystandardizedresiduals);
res_c1 := LinearFit([1, d, w2, w3, w4, w5, w6, d*w2], x_ind, Pall, [d, w2, w3, w4, w5, w6], output = residuals);
fitted_c1 := Vector(Dimensions(Pall), i -> Pall[i] - res_c1[i]);
ShapiroWilkWTest(Std_c1);
NULL;
NULL;
min_xview_c1 := min(dc_all) - 0.05*(max(dc_all) - min(dc_all));
max_xview_c1 := max(dc_all) + 0.05*(max(dc_all) - min(dc_all));

Sp1_c1 := ScatterPlot(dc_all, Std_c1, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([min_xview_c1, 2], [max_xview_c1, 2], color = red, linestyle = dash));
DL2A := display(line([min_xview_c1, -2], [max_xview_c1, -2], color = red, linestyle = dash));
DL3A := display(line([min_xview_c1, 0], [max_xview_c1, 0], color = blue, linestyle = dash), view = [min_xview_c1 .. max_xview_c1, -4 .. 4], gridlines);
display(Sp1_c1, DL1A, DL2A, DL3A);

NULL;
NULL;
NULL;
NULL;
min_fit_c1 := min(fitted_c1) - 0.05*(max(fitted_c1) - min(fitted_c1));
max_fit_c1 := max(fitted_c1) + 0.05*(max(fitted_c1) - min(fitted_c1));

Sp1_fit_c1 := ScatterPlot(fitted_c1, Std_c1, labels = ["Fitted Pressure (psi)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([min_fit_c1, 2], [max_fit_c1, 2], color = red, linestyle = dash));
DL2A := display(line([min_fit_c1, -2], [max_fit_c1, -2], color = red, linestyle = dash));
DL3A := display(line([min_fit_c1, 0], [max_fit_c1, 0], color = blue, linestyle = dash), view = [min_fit_c1 .. max_fit_c1, -4 .. 4], gridlines);
display(Sp1_fit_c1, DL1A, DL2A, DL3A);

NULL;
res_w1_c1 := res_c1[1 .. 8];

pe(nrc1);
NULL;
NULL;
NULL;NULL;
# 
res1_inter := LinearFit([1, d, r, d*r], x1, p1, [d, r], output = residuals);
pred1_inter := [seq(p1[i] - res1_inter[i], i = 1 .. Dimension(p1))];
max(pred1_inter);
min(pred1_inter);
NULL;

NULL;
eq1 := PowerFit(pred1_inter, abs~(res1_inter), u, summarize = embed);
# Model:
# 0.018219791*u^0.886751475666327393;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -4.00525;
# 8.07383;
# -0.496078;
# 0.621566;
# Parameter 2
# 0.886751;
# 0.946059;
# 0.937311;
# 0.352178;
# R-squared:
# 0.794767;
# Adjusted R-squared:
# 0.788252;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 213.425;
# 3.38769;
# 1.84057;
# 63;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -5.59628;
# -0.811677;
# 0.584170;
# 1.21379;
# 1.71123;
PA1 := plot(eq1, u = 3058 .. 6672, color = red, linestyle = "dash", legend = "Powerfit");
NULL;
NULL;

NULL;
eq2 := LogarithmicFit(pred1_inter, abs~(res1_inter), u, summarize = embed);
# Model:
# 327.81989 - 30.069806*ln(u);
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 327.820;
# 219.484;
# 1.49359;
# 0.140274;
# Parameter 2
# -30.0698;
# 25.7183;
# -1.16920;
# 0.246728;
# R-squared:
# 0.0212380;
# Adjusted R-squared:
# 0.00570214;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 157722.;
# 2503.52;
# 50.0352;
# 63;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -77.4111;
# -43.1202;
# 5.30991;
# 14.2797;
# 114.798;
NULL;
PA2 := plot(eq2, u = 3145 .. 6668, color = blue, linestyle = "dashdot", legend = "Logarithmicfit");
NULL;

NULL;NULL;
eq3 := LinearFit([1, u], pred1_inter, abs~(res1_inter), u, summarize = embed);
# Model:
# 109.69016 - 0.0073705094*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 109.690;
# 28.8274;
# 3.80507;
# 0.000323125;
# Parameter 2
# -0.00737051;
# 0.00540599;
# -1.36340;
# 0.177610;
# R-squared:
# 0.0286599;
# Adjusted R-squared:
# 0.0132418;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 156526.;
# 2484.54;
# 49.8451;
# 63;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -79.2040;
# -40.5999;
# 3.80725;
# 14.4606;
# 113.490;
NULL;
PA3 := plot(eq3, u = 3137 .. 6646, color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;

NULL;
NULL;
min_xview1_inter := min(pred1_inter) - 0.05*(max(pred1_inter) - min(pred1_inter));
max_xview1_inter := max(pred1_inter) + 0.05*(max(pred1_inter) - min(pred1_inter));
min_yview1_inter := min(abs~(res1_inter)) - 0.05*(max(abs~(res1_inter)) - min(abs~(res1_inter)));
max_yview1_inter := max(abs~(res1_inter)) + 0.05*(max(abs~(res1_inter)) - min(abs~(res1_inter)));

NULL;
NULL;

SP_inter := ScatterPlot(pred1_inter, abs~(res1_inter), view = [min_xview1_inter .. max_xview1_inter, min_yview1_inter .. max_yview1_inter]);
display(SP_inter, PA1, PA2, PA3, labels = ["Pred. Pressure (psi)", "Absolute residual"], color = red, labeldirections = [horizontal, vertical], gridlines, title = "Variance Regression from interaction residuals", legendstyle = [location = right]);

NULL;
NULL;
reseqpred := unapply(eq3, u);
reseqpred2 := reseqpred~([seq('pred1_inter[i]', i = 1 .. nops(pred1_inter))]);
Wei := [seq(1/reseqpred2[i]^2, i = 1 .. nops(pred1_inter))];
well1_intermodel_we := LinearFit([1, d, r, d*r], x1, p1, [d, r], weights = Wei, summarize = embed);
# Model:
# 5195.9224 + 0.69700627*d - 510.12886*r - 0.36418860*d*r;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 5195.92;
# 12.1012;
# 429.372;
# 0.;
# Parameter 2
# 0.697006;
# 0.00752998;
# 92.5641;
# 0.;
# Parameter 3
# -510.129;
# 2362.99;
# -0.215883;
# 0.829800;
# Parameter 4
# -0.364189;
# 1.41781;
# -0.256866;
# 0.798146;
# R-squared:
# 0.999999;
# Adjusted R-squared:
# 0.999999;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 93.2919;
# 1.52938;
# 1.23668;
# 61;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -2.45605;
# -0.820329;
# -0.00138109;
# 1.07807;
# 2.05689;
NULL;
NULL;
NULL;
Std1_inter_we := LinearFit([1, d, r, d*r], x1, p1, [d, r], weights = Wei, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std1_inter_we);
Sp1_inter_we := ScatterPlot(dc1, Std1_inter_we, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A_we := display(line([-3500, 2], [2500, 2], color = red, linestyle = dash));
DL2A_we := display(line([-3500, -2], [2500, -2], color = red, linestyle = dash));
DL3A_we := display(line([-3500, 0], [2500, 0], color = blue, linestyle = dash), view = [-3500 .. 2500, -3 .. 3], gridlines);
display(Sp1_inter_we, DL1A_we, DL2A_we, DL3A_we);

NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
fit_w2w4slope := LinearFit([1, d, w2, w3, w4, w5, w6, d*w2, d*w4], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 4428.1807 + 0.33021046*d - 17.796848*w2 - 2.9182586*w3 - 5.9722916*w4 + 6.6784801*w5 + 8.1385136*w6 + 0.047016158*d*w2 - 0.045647493*d*w4;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4428.18;
# 5.95611;
# 743.469;
# 0.;
# Parameter 2
# 0.330210;
# 0.00661699;
# 49.9034;
# 0.;
# Parameter 3
# -17.7968;
# 7.13893;
# -2.49293;
# 0.0190995;
# Parameter 4
# -2.91826;
# 9.52227;
# -0.306467;
# 0.761600;
# Parameter 5
# -5.97229;
# 9.21349;
# -0.648211;
# 0.522323;
# Parameter 6
# 6.67848;
# 5.23972;
# 1.27459;
# 0.213316;
# Parameter 7
# 8.13851;
# 10.6851;
# 0.761672;
# 0.452858;
# Parameter 8
# 0.0470162;
# 0.0119287;
# 3.94142;
# 0.000516656;
# Parameter 9
# -0.0456475;
# 0.0239620;
# -1.90499;
# 0.0674842;
# R-squared:
# 0.999992;
# Adjusted R-squared:
# 0.999990;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 10.3341;
# 0.382743;
# 0.618662;
# 27;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.03925;
# -0.391893;
# 0.0821414;
# 0.291353;
# 1.79396;
NULL;
NULL;
NULL;
NULL;
NULL;
fit_commonquad := LinearFit([1, d, d^2, w2, w3, w4, w5, w6, d*w2, d*w3, d*w4, d*w5, d*w6], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 4258.7696 - 0.048960779*d - 0.00021199698*d^2 + 118.09730*w2 + 94.784371*w3 + 143.32248*w4 + 173.17351*w5 + 71.621551*w6 + 0.59500805*d*w2 + 0.62651827*d*w3 + 0.20282611*d*w4 + 0.32900509*d*w5 + 0.67905593*d*w6;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4258.77;
# 232.071;
# 18.3512;
# 3.10862*10^(-15);
# Parameter 2
# -0.0489608;
# 0.515537;
# -0.0949705;
# 0.925161;
# Parameter 3
# -0.000211997;
# 0.000286198;
# -0.740736;
# 0.466349;
# Parameter 4
# 118.097;
# 186.908;
# 0.631847;
# 0.533718;
# Parameter 5
# 94.7844;
# 154.253;
# 0.614473;
# 0.544934;
# Parameter 6
# 143.322;
# 205.071;
# 0.698891;
# 0.491628;
# Parameter 7
# 173.174;
# 228.578;
# 0.757614;
# 0.456375;
# Parameter 8
# 71.6216;
# 86.0343;
# 0.832477;
# 0.413701;
# Parameter 9
# 0.595008;
# 0.743494;
# 0.800286;
# 0.431734;
# Parameter 10
# 0.626518;
# 0.826510;
# 0.758028;
# 0.456131;
# Parameter 11
# 0.202826;
# 0.340025;
# 0.596504;
# 0.556665;
# Parameter 12
# 0.329005;
# 0.452391;
# 0.727258;
# 0.474406;
# Parameter 13
# 0.679056;
# 0.925609;
# 0.733632;
# 0.470586;
# R-squared:
# 0.999993;
# Adjusted R-squared:
# 0.999989;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 9.97844;
# 0.433845;
# 0.658669;
# 23;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.06195;
# -0.330503;
# 0.0107032;
# 0.224153;
# 1.91215;
NULL;
NULL;
NULL;
NULL;
fit_commonquad := LinearFit([1, d, d^2, w2, w3, w4, w5, w6, d*w2, d*w3, d*w4, d*w5, d*w6, d^2*w2, d^2*w3, d^2*w4, d^2*w5, d^2*w6], x_ind, Pall, [d, w2, w3, w4, w5, w6], summarize = embed);
# Model:
# 3679.7092 - 1.3359805*d - 0.00092660194*d^2 + 1043.4637*w2 + 755.88990*w3 + 515.71846*w4 + 718.64316*w5 + 576.31047*w6 + 0.13772655*d*w2 + 1.6084552*d*w3 + 0.14712662*d*w4 + 1.0053583*d*w5 + 2.1739318*d*w6 + 0.0029050158*d^2*w2 + 0.00099818777*d^2*w3 - 0.0014633412*d^2*w4 - 0.0020220876*d^2*w5 + 0.00056952563*d^2*w6;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 3679.71;
# 165.746;
# 22.2008;
# 1.57652*10^(-14);
# Parameter 2
# -1.33598;
# 0.368291;
# -3.62752;
# 0.00192562;
# Parameter 3
# -0.000926602;
# 0.000204472;
# -4.53169;
# 0.000258308;
# Parameter 4
# 1043.46;
# 173.087;
# 6.02854;
# 0.0000106307;
# Parameter 5
# 755.890;
# 2866.48;
# 0.263700;
# 0.795006;
# Parameter 6
# 515.718;
# 200.380;
# 2.57371;
# 0.0191265;
# Parameter 7
# 718.643;
# 166.428;
# 4.31803;
# 0.000414205;
# Parameter 8
# 576.310;
# 227.248;
# 2.53604;
# 0.0206947;
# Parameter 9
# 0.137727;
# 0.445706;
# 0.309008;
# 0.760864;
# Parameter 10
# 1.60846;
# 10.6473;
# 0.151068;
# 0.881603;
# Parameter 11
# 0.147127;
# 0.818797;
# 0.179686;
# 0.859406;
# Parameter 12
# 1.00536;
# 0.458243;
# 2.19394;
# 0.0416078;
# Parameter 13
# 2.17393;
# 0.569496;
# 3.81729;
# 0.00126181;
# Parameter 14
# 0.00290502;
# 0.000375676;
# 7.73277;
# 3.96225*10^(-7);
# Parameter 15
# 0.000998188;
# 0.00989305;
# 0.100898;
# 0.920747;
# Parameter 16
# -0.00146334;
# 0.00120351;
# -1.21589;
# 0.239731;
# Parameter 17
# -0.00202209;
# 0.00123759;
# -1.63389;
# 0.119651;
# Parameter 18
# 0.000569526;
# 0.000365671;
# 1.55748;
# 0.136764;
# R-squared:
# 0.999998;
# Adjusted R-squared:
# 0.999997;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 2.06098;
# 0.114499;
# 0.338377;
# 18;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.819019;
# -0.0818196;
# 7.80916*10^(-14);
# 0.0813423;
# 0.691052;
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;# 
;
x1 := <dc1 | rc1>;
Dimension(x1);
NULL;
NULL;
NULL;
NULL;
NULL;
NULL;
x_min1 := min(seq(d1[i], i = 1 .. Dimension(d1)));
x_max1 := max(seq(d1[i], i = 1 .. Dimension(d1)));
y_min1 := min(seq(p1[i], i = 1 .. Dimension(p1)));
y_max1 := max(seq(p1[i], i = 1 .. Dimension(p1)));
NULL;
NULL;
xmargin1 := 0.03*(x_max1 - x_min1);
ymargin1 := 0.03*(y_max1 - y_min1);
NULL;
NULL;
xview1 := x_min1 - xmargin1 .. x_max1 + xmargin1;
yview1 := y_min1 - ymargin1 .. y_max1 + ymargin1;
NULL;
