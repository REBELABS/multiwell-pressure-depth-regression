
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
NULL;#  (Pressure, TVDSS)
NULL;
NULL;
n1 := RowDimension(well1_fs);
d1 := well1_fs(2 .. n1, 1);
p1 := well1_fs(2 .. n1, 2);
rc1 := well1_fs(2 .. n1, 4);
NULL;
n2 := RowDimension(well2_fs);
d2 := well2_fs(2 .. n2, 1);
p2 := well2_fs(2 .. n2, 2);
rc2 := well2_fs(2 .. n2, 4);NULL;
NULL;
n3 := RowDimension(well3_fs);
d3 := well3_fs(2 .. n3, 1);
p3 := well3_fs(2 .. n3, 2);
rc3 := well3_fs(2 .. n3, 4);
NULL;
n4 := RowDimension(well4_fs);
d4 := well4_fs(2 .. n4, 1);
p4 := well4_fs(2 .. n4, 2);
rc4 := well4_fs(2 .. n4, 4);
NULL;
n5 := RowDimension(well5_fs);
d5 := well5_fs(2 .. n5, 1);
p5 := well5_fs(2 .. n5, 2);
rc5 := well5_fs(2 .. n5, 4);
NULL;
n6 := RowDimension(well6_fs);
d6 := well6_fs(2 .. n6, 1);
p6 := well6_fs(2 .. n6, 2);
rc6 := well6_fs(2 .. n6, 4);
NULL;
;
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
;
NULL;
r_index1 := select(i -> rc1[i] = 1, [$ (1 .. Dimension(rc1))]);
nr_index1 := remove(i -> rc1[i] = 1, [$ (1 .. Dimension(rc1))]);
r_index2 := select(i -> rc2[i] = 1, [$ (1 .. Dimension(rc2))]);
nr_index2 := remove(i -> rc2[i] = 1, [$ (1 .. Dimension(rc2))]);
r_index3 := select(i -> rc3[i] = 1, [$ (1 .. Dimension(rc3))]);
nr_index3 := remove(i -> rc3[i] = 1, [$ (1 .. Dimension(rc3))]);
r_index4 := select(i -> rc4[i] = 1, [$ (1 .. Dimension(rc4))]);
nr_index4 := remove(i -> rc4[i] = 1, [$ (1 .. Dimension(rc4))]);
r_index5 := select(i -> rc5[i] = 1, [$ (1 .. Dimension(rc5))]);
nr_index5 := remove(i -> rc5[i] = 1, [$ (1 .. Dimension(rc5))]);
r_index6 := select(i -> rc6[i] = 1, [$ (1 .. Dimension(rc6))]);
nr_index6 := remove(i -> rc6[i] = 1, [$ (1 .. Dimension(rc6))]);
NULL;
NULL;
res_points1 := [seq([d1[i], p1[i]], i = r_index1)];
nres_points1 := [seq([d1[i], p1[i]], i = nr_index1)];
res_points2 := seq([d2[i], p2[i]], i = r_index2);
nres_points2 := seq([d2[i], p2[i]], i = nr_index2);
res_points3 := seq([d3[i], p3[i]], i = r_index3);
nres_points3 := seq([d3[i], p3[i]], i = nr_index3);
res_points4 := seq([d4[i], p4[i]], i = r_index4);
nres_points4 := seq([d4[i], p4[i]], i = nr_index4);
res_points5 := seq([d5[i], p5[i]], i = r_index5);
nres_points5 := seq([d5[i], p5[i]], i = nr_index5);
res_points6 := seq([d6[i], p6[i]], i = r_index6);
nres_points6 := seq([d6[i], p6[i]], i = nr_index6);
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
NULL;
NULL;
plot_res1 := pointplot(res_points1, color = green, symbol = soliddiamond, symbolsize = 9, legend = "Reservoir");
plot_nres1 := pointplot(nres_points1, color = red, symbol = solidcircle, symbolsize = 6, legend = "Non-reservoir");
well1_plot := display([plot_nres1, plot_res1], labels = ["TVDSS (ft)", "Pressure (psi)"], labeldirections = [horizontal, vertical], legendstyle = [location = right], title = "Well 1: Pressure vs TVDSS", axes = boxed, size = [900, 650], view = [xview1, yview1], titlefont = [times, bold, 14], labelfont = [times, bold, 12], axesfont = [times, roman, 10], gridlines);
NULL;
NULL;
NULL;
NULL;
n1 := Dimension(d1);
NULL;
NULL;
d_ref1 := Mean(d1);
NULL;NULL;
NULL;
dc1 := Vector([seq(d1[i] - d_ref1, i = 1 .. n1)]);
type(dc1, Vector);
NULL;
NULL;
NULL;# 
;
x1 := <dc1 | rc1>;
Dimension(x1);
NULL;
NULL;
well1_intermodel := LinearFit([1, d, r, d*r], x1, p1, [d, r], summarize = embed);
# Model:
# 5198.2645 + 0.68976403*d - 512.41618*r - 0.35691347*d*r;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 5198.26;
# 12.0085;
# 432.882;
# 0.;
# Parameter 2
# 0.689764;
# 0.00717752;
# 96.1006;
# 0.;
# Parameter 3
# -512.416;
# 2164.60;
# -0.236726;
# 0.813663;
# Parameter 4
# -0.356913;
# 1.29875;
# -0.274814;
# 0.784388;
# R-squared:
# 0.994251;
# Adjusted R-squared:
# 0.993968;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 491599.;
# 8058.99;
# 89.7719;
# 61;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -187.373;
# -58.4382;
# -0.108584;
# 76.3096;
# 140.660;
NULL;
NULL;
NULL;
NULL;
Std1_inter := LinearFit([1, d, r, d*r], x1, p1, [d, r], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std1_inter);
max(dc1);
min(dc1);
Sp1_inter := ScatterPlot(dc1, Std1_inter, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([-3500, 2], [2500, 2], color = red, linestyle = dash));
DL2A := display(line([-3500, -2], [2500, -2], color = red, linestyle = dash));
DL3A := display(line([-3500, 0], [2500, 0], color = blue, linestyle = dash), view = [-3500 .. 2500, -3 .. 3], gridlines);
display(Sp1_inter, DL1A, DL2A, DL3A);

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
NULL;#  and differentiation
NULL;
NULL;
NULL;
res_points1d := Vector([seq(d1[i], i = r_index1)]);
res_points2d := Vector([seq(d2[i], i = r_index2)]);
res_points3d := Vector([seq(d3[i], i = r_index3)]);
res_points4d := Vector([seq(d4[i], i = r_index4)]);
res_points5d := Vector([seq(d5[i], i = r_index5)]);
res_points6d := Vector([seq(d6[i], i = r_index6)]);
NULL;

NULL;
NULL;
n1d := Dimension(res_points1d);
n2d := Dimension(res_points2d);
n3d := Dimension(res_points3d);
n4d := Dimension(res_points4d);
n5d := Dimension(res_points5d);
n6d := Dimension(res_points6d);

NULL;
d_ref1d := Mean(res_points1d);
d_ref2d := Mean(res_points2d);
d_ref3d := Mean(res_points3d);
d_ref4d := Mean(res_points4d);
d_ref5d := Mean(res_points5d);
d_ref6d := Mean(res_points6d);
NULL;
NULL;
NULL;
dc1d := Vector([seq(res_points1d[i] - d_ref1d, i = 1 .. n1d)]);
dc2d := Vector([seq(res_points2d[i] - d_ref2d, i = 1 .. n2d)]);
dc3d := Vector([seq(res_points3d[i] - d_ref3d, i = 1 .. n3d)]);
dc4d := Vector([seq(res_points4d[i] - d_ref4d, i = 1 .. n4d)]);
dc5d := Vector([seq(res_points5d[i] - d_ref5d, i = 1 .. n5d)]);
dc6d := Vector([seq(res_points6d[i] - d_ref6d, i = 1 .. n6d)]);
type(dc1d, Vector);
NULL;
NULL;
res_points1p := Vector([seq(p1[i], i = r_index1)]);
res_points2p := Vector([seq(p2[i], i = r_index2)]);
res_points3p := Vector([seq(p3[i], i = r_index3)]);
res_points4p := Vector([seq(p4[i], i = r_index4)]);
res_points5p := Vector([seq(p5[i], i = r_index5)]);
res_points6p := Vector([seq(p6[i], i = r_index6)]);
NULL;
NULL;
NULL;
NULL;
xview1 := min(res_points1d) - 0.05*(max(res_points1d) - min(res_points1d)) .. max(res_points1d) + 0.05*(max(res_points1d) - min(res_points1d));
yview1 := min(res_points1p) - 0.05*(max(res_points1p) - min(res_points1p)) .. max(res_points1p) + 0.05*(max(res_points1p) - min(res_points1p));
NULL;
NULL;

NULL;
# 

well1_plot := pointplot(res_points1d, res_points1p, labels = ["TVDSS (ft)", "Pressure (psi)"], labeldirections = [horizontal, vertical], title = "Well 1 reservior pressure-depth relationship", titlefont = [times, bold, 14], labelfont = [times, bold, 12], axesfont = [times, roman, 10], symbol = solidcircle, symbolsize = 10, axes = boxed, view = [xview1, yview1], gridlines);
NULL;
NULL;
well1_linear := LinearFit([1, d], dc1d, res_points1p, [d], summarize = embed);
# Model:
# 4131.1512 + 0.33285057*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4131.15;
# 0.240220;
# 17197.4;
# 0.;
# Parameter 2
# 0.332851;
# 0.00982948;
# 33.8625;
# 4.41612*10^(-8);
# R-squared:
# 0.994795;
# Adjusted R-squared:
# 0.993927;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 2.76986;
# 0.461644;
# 0.679444;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.13957;
# -0.488622;
# 0.308796;
# 0.377394;
# 0.638750;
NULL;
NULL;

Std1_lin := LinearFit([1, d], dc1d, res_points1p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std1_lin);
max(Std1_lin);
min(Std1_lin);
NULL;
NULL;
xstd1_min := min(dc1d) - 0.05*(max(dc1d) - min(dc1d));
xstd1_max := max(dc1d) + 0.05*(max(dc1d) - min(dc1d));
NULL;
NULL;
Sp1_lin := ScatterPlot(dc1d, Std1_lin, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd1_min, 2], [xstd1_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd1_min, -2], [xstd1_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd1_min, 0], [xstd1_max, 0], color = blue, linestyle = dash), view = [xstd1_min .. xstd1_max, -3 .. 3], gridlines);
display(Sp1_lin, DL1A, DL2A, DL3A);

NULL;
NULL;
NULL;
well1_quad := LinearFit([1, d, d^2], dc1d, res_points1p, [d], summarize = embed);
# Model:
# 4131.7047 + 0.33100512*d - 0.00092660194*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4131.70;
# 0.146165;
# 28267.5;
# 0.;
# Parameter 2
# 0.331005;
# 0.00419985;
# 78.8136;
# 6.23089*10^(-9);
# Parameter 3
# -0.000926602;
# 0.000174820;
# -5.30031;
# 0.00319124;
# R-squared:
# 0.999214;
# Adjusted R-squared:
# 0.998899;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.418493;
# 0.0836986;
# 0.289307;
# 5;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.284844;
# -0.183533;
# -0.0116113;
# 0.0763456;
# 0.505587;
NULL;
NULL;
NULL;

Std1_quad := LinearFit([1, d, d^2], dc1d, res_points1p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std1_quad);
max(Std1_quad);
min(Std1_quad);
NULL;
NULL;
xstd1_min := min(dc1d) - 0.05*(max(dc1d) - min(dc1d));
xstd1_max := max(dc1d) + 0.05*(max(dc1d) - min(dc1d));
NULL;
NULL;
Sp1_quad := ScatterPlot(dc1d, Std1_quad, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd1_min, 2], [xstd1_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd1_min, -2], [xstd1_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd1_min, 0], [xstd1_max, 0], color = blue, linestyle = dash), view = [xstd1_min .. xstd1_max, -3 .. 3], gridlines);
display(Sp1_quad, DL1A, DL2A, DL3A);


NULL;NULL;
# 
res1_quad := LinearFit([1, d, d^2], dc1d, res_points1p, [d], output = residuals);

NULL;

# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc1d);
min(dc1d);
NULL;
NULL;
NULL;
NULL;
log_trans := ln~(abs~(res1_quad));
log_trans_spread := LinearFit([1, u], dc1d, log_trans, u, summarize = embed);
# Model:
# -2.1974939 + 0.029117619*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -2.19749;
# 0.256809;
# -8.55691;
# 0.000139806;
# Parameter 2
# 0.0291176;
# 0.0105083;
# 2.77092;
# 0.0323832;
# R-squared:
# 0.561339;
# Adjusted R-squared:
# 0.488228;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 3.16565;
# 0.527608;
# 0.726366;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.26520;
# -0.343698;
# 0.0622254;
# 0.560844;
# 0.758400;
PA2_quad := plot(exp(log_trans_spread), u = -39 .. 38, color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;NULL;
eq3_quad := LinearFit([1, u], dc1d, abs~(res1_quad), u, summarize = embed);
# Model:
# 0.16964491 + 0.0043383243*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.169645;
# 0.0452610;
# 3.74814;
# 0.00953057;
# Parameter 2
# 0.00433832;
# 0.00185202;
# 2.34248;
# 0.0576482;
# R-squared:
# 0.477680;
# Adjusted R-squared:
# 0.390626;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0983310;
# 0.0163885;
# 0.128018;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.183261;
# -0.0698700;
# 0.00280706;
# 0.0476972;
# 0.223145;
PA3_quad := plot(eq3_quad, u = -39 .. 38, color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;


NULL;
NULL;
min_xview1_quad := min(dc1d) - 0.05*(max(dc1d) - min(dc1d));
max_xview1_quad := max(dc1d) + 0.05*(max(dc1d) - min(dc1d));
min_yview1_quad := min(abs~(res1_quad)) - 0.05*(max(abs~(res1_quad)) - min(abs~(res1_quad)));
max_yview1_quad := max(abs~(res1_quad)) + 0.05*(max(abs~(res1_quad)) - min(abs~(res1_quad)));
NULL;
NULL;

NULL;
SP_quad := ScatterPlot(dc1d, abs~(res1_quad), view = [min_xview1_quad .. max_xview1_quad, min_yview1_quad .. max_yview1_quad]);
display(SP_quad, PA3_quad, PA2_quad, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 1: Variance Regression from quadratic residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred2 := unapply(exp(log_trans_spread), u);
reseqpred3 := unapply(eq3_quad, u);
reseqpred2 := reseqpred2~([seq('dc1d[i]', i = 1 .. Dimension(dc1d))]);
reseqpred3 := reseqpred3~([seq('dc1d[i]', i = 1 .. Dimension(dc1d))]);
Wei2 := [seq(1/reseqpred2[i]^2, i = 1 .. Dimension(dc1d))];
Wei3 := [seq(1/reseqpred3[i]^2, i = 1 .. Dimension(dc1d))];
NULL;
NULL;
well1_quadmodel_we2 := LinearFit([1, d, d^2], dc1d, res_points1p, [d], weights = Wei2, summarize = embed);
# Model:
# 4131.6653 + 0.33148055*d - 0.00086039817*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4131.67;
# 0.0812130;
# 50874.5;
# 0.;
# Parameter 2
# 0.331481;
# 0.00449590;
# 73.7295;
# 8.69443*10^(-9);
# Parameter 3
# -0.000860398;
# 0.000126895;
# -6.78042;
# 0.00106117;
# R-squared:
# 0.976520;
# Adjusted R-squared:
# 0.967128;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 12.4943;
# 2.49886;
# 1.58078;
# 5;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.75835;
# -0.997566;
# -0.347083;
# 1.21555;
# 2.05982;
NULL;
NULL;
well1_quadmodel_we3 := LinearFit([1, d, d^2], dc1d, res_points1p, [d], weights = Wei3, summarize = embed);
# Model:
# 4131.7095 + 0.33020184*d - 0.00093464223*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4131.71;
# 0.0850619;
# 48573.0;
# 0.;
# Parameter 2
# 0.330202;
# 0.00397409;
# 83.0886;
# 4.78546*10^(-9);
# Parameter 3
# -0.000934642;
# 0.000101153;
# -9.23991;
# 0.000249431;
# R-squared:
# 0.984631;
# Adjusted R-squared:
# 0.978484;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 8.17799;
# 1.63560;
# 1.27890;
# 5;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.41157;
# -0.881113;
# -0.0876616;
# 0.762357;
# 1.86625;
NULL;
NULL;
NULL;
Std1_quad_we2 := LinearFit([1, d, d^2], dc1d, res_points1p, [d], weights = Wei2, output = internallystandardizedresiduals);
Std1_quad_we3 := LinearFit([1, d, d^2], dc1d, res_points1p, [d], weights = Wei3, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std1_quad_we2);
ShapiroWilkWTest(Std1_quad_we3);
Sp1_quad_we2 := ScatterPlot(dc1d, Std1_quad_we2, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 1: log-absolute-residual variance weights Standardized Residual plot");
Sp1_quad_we3 := ScatterPlot(dc1d, Std1_quad_we3, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 1: linearfit-absolute-residual variance weights Standardized Residual plot");
DL1A_we := display(line([-3500, 2], [2500, 2], color = red, linestyle = dash));
DL2A_we := display(line([-3500, -2], [2500, -2], color = red, linestyle = dash));
DL3A_we := display(line([-3500, 0], [2500, 0], color = blue, linestyle = dash), view = [-3500 .. 2500, -3 .. 3], gridlines);
display(Sp1_quad_we2, DL1A, DL2A, DL3A);
display(Sp1_quad_we3, DL1A, DL2A, DL3A);
NULL;
# # Differentiation of the selected model
well1_gradient := diff(well1_quadmodel_we2, d);
NULL;
NULL;
NULL;
well2_linear := LinearFit([1, d], dc2d, res_points2p, [d], summarize = embed);
# Model:
# 4559.7589 + 0.37722662*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4559.76;
# 0.309948;
# 14711.4;
# 0.;
# Parameter 2
# 0.377227;
# 0.0149175;
# 25.2874;
# 3.86126*10^(-8);
# R-squared:
# 0.989172;
# Adjusted R-squared:
# 0.987625;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 6.05226;
# 0.864609;
# 0.929843;
# 7;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.993139;
# -0.660552;
# -0.218848;
# 0.549955;
# 1.79396;
NULL;
NULL;

Std2_lin := LinearFit([1, d], dc2d, res_points2p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std2_lin);
NULL;
NULL;
xstd2_min := min(dc2d) - 0.05*(max(dc2d) - min(dc2d));
xstd2_max := max(dc2d) + 0.05*(max(dc2d) - min(dc2d));
NULL;
NULL;
Sp2_lin := ScatterPlot(dc2d, Std2_lin, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd2_min, 2], [xstd2_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd2_min, -2], [xstd2_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd2_min, 0], [xstd2_max, 0], color = blue, linestyle = dash), view = [xstd2_min .. xstd2_max, -3 .. 3], gridlines);
display(Sp2_lin, DL1A, DL2A, DL3A);

NULL;
NULL;
NULL;
well2_quad := LinearFit([1, d, d^2], dc2d, res_points2p, [d], summarize = embed);
# Model:
# 4558.9048 + 0.36857986*d + 0.0019784139*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4558.90;
# 0.264611;
# 17228.7;
# 0.;
# Parameter 2
# 0.368580;
# 0.00838572;
# 43.9533;
# 9.28583*10^(-9);
# Parameter 3
# 0.00197841;
# 0.000471879;
# 4.19263;
# 0.00573252;
# R-squared:
# 0.997244;
# Adjusted R-squared:
# 0.996326;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 1.54014;
# 0.256690;
# 0.506646;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.819019;
# -0.316019;
# 0.0960604;
# 0.259623;
# 0.691052;
NULL;
NULL;
NULL;

Std2_quad := LinearFit([1, d, d^2], dc2d, res_points2p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std2_quad);
NULL;
NULL;
Sp2_quad := ScatterPlot(dc2d, Std2_quad, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
display(Sp2_quad, DL1A, DL2A, DL3A);


NULL;NULL;
# 
res2_quad := LinearFit([1, d, d^2], dc2d, res_points2p, [d], output = residuals);
# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc1d);
min(dc1d);
NULL;
NULL;
NULL;
NULL;
log_trans2 := ln~(abs~(res2_quad));
log_trans2_spread := LinearFit([1, u], dc2d, log_trans2, u, summarize = embed);
# Model:
# -1.5531932 + 0.034527851*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -1.55319;
# 0.313989;
# -4.94666;
# 0.00166254;
# Parameter 2
# 0.0345279;
# 0.0151120;
# 2.28479;
# 0.0562375;
# R-squared:
# 0.427182;
# Adjusted R-squared:
# 0.345351;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 6.21109;
# 0.887299;
# 0.941966;
# 7;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.61683;
# -0.346468;
# 0.0464882;
# 0.550102;
# 1.30144;
PA2_quad := plot(exp(log_trans2_spread), u = min(dc2d) .. max(dc2d), color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;NULL;
eq3_quad := LinearFit([1, u], dc2d, abs~(res2_quad), u, summarize = embed);
# Model:
# 0.32633678 + 0.0093580628*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.326337;
# 0.0619048;
# 5.27159;
# 0.00115861;
# Parameter 2
# 0.00935806;
# 0.00297943;
# 3.14089;
# 0.0163589;
# R-squared:
# 0.584944;
# Adjusted R-squared:
# 0.525650;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.241429;
# 0.0344899;
# 0.185714;
# 7;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.297956;
# -0.0984393;
# -0.0397658;
# 0.142760;
# 0.241584;
PA3_quad := plot(eq3_quad, u = min(dc2d) .. max(dc2d), color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;


NULL;
NULL;
min_xview2_quad := min(dc2d) - 0.05*(max(dc2d) - min(dc2d));
max_xview2_quad := max(dc2d) + 0.05*(max(dc2d) - min(dc2d));
min_yview2_quad := min(abs~(res2_quad)) - 0.05*(max(abs~(res2_quad)) - min(abs~(res2_quad)));
max_yview2_quad := max(abs~(res2_quad)) + 0.05*(max(abs~(res2_quad)) - min(abs~(res2_quad)));
NULL;
NULL;

NULL;
SP_quad2 := ScatterPlot(dc2d, abs~(res2_quad), view = [min_xview2_quad .. max_xview2_quad, min_yview2_quad .. max_yview2_quad]);
display(SP_quad2, PA2_quad, PA3_quad, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 2: Variance Regression from quadratic residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred22 := unapply(exp(log_trans2_spread), u);
reseqpred23 := unapply(eq3_quad, u);
reseqpred22 := reseqpred22~([seq('dc2d[i]', i = 1 .. Dimension(dc2d))]);
reseqpred23 := reseqpred23~([seq('dc2d[i]', i = 1 .. Dimension(dc2d))]);
Wei22 := [seq(1/reseqpred22[i]^2, i = 1 .. Dimension(dc2d))];
Wei23 := [seq(1/reseqpred23[i]^2, i = 1 .. Dimension(dc2d))];
NULL;
NULL;
well2_quadmodel_we22 := LinearFit([1, d, d^2], dc2d, res_points2p, [d], weights = Wei22, summarize = embed);
# Model:
# 4559.1879 + 0.36406923*d + 0.0011684329*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4559.19;
# 0.136335;
# 33441.0;
# 0.;
# Parameter 2
# 0.364069;
# 0.00736403;
# 49.4388;
# 4.59303*10^(-9);
# Parameter 3
# 0.00116843;
# 0.000321124;
# 3.63858;
# 0.0108533;
# R-squared:
# 0.982143;
# Adjusted R-squared:
# 0.976190;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 9.98107;
# 1.66351;
# 1.28977;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.35245;
# -0.842899;
# -0.249886;
# 0.736294;
# 2.18494;
NULL;
NULL;
well2_quadmodel_we23 := LinearFit([1, d, d^2], dc2d, res_points2p, [d], weights = Wei23, summarize = embed);
# Model:
# 4559.2224 + 0.36840144*d + 0.0012426717*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4559.22;
# 0.181528;
# 25115.8;
# 0.;
# Parameter 2
# 0.368401;
# 0.00756418;
# 48.7034;
# 5.02421*10^(-9);
# Parameter 3
# 0.00124267;
# 0.000340442;
# 3.65018;
# 0.0107041;
# R-squared:
# 0.984033;
# Adjusted R-squared:
# 0.978710;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 8.92467;
# 1.48744;
# 1.21961;
# 6;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.22586;
# -0.903933;
# -0.274313;
# 0.665900;
# 1.89404;
NULL;
NULL;

NULL;
Std2_quad_we22 := LinearFit([1, d, d^2], dc2d, res_points2p, [d], weights = Wei22, output = internallystandardizedresiduals);
Std2_quad_we23 := LinearFit([1, d, d^2], dc2d, res_points2p, [d], weights = Wei23, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std2_quad_we22);
ShapiroWilkWTest(Std2_quad_we23);
Sp2_quad_we22 := ScatterPlot(dc2d, Std2_quad_we22, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 2: log-absolute-residual variance weights Standardized Residual plot");
Sp2_quad_we23 := ScatterPlot(dc2d, Std2_quad_we23, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 2: linearfit-absolute-residual variance weights Standardized Residual plot");
display(Sp2_quad_we22, DL1A, DL2A, DL3A);
display(Sp2_quad_we23, DL1A, DL2A, DL3A);
NULL;
# # Differentiation of the selected model
well2_gradient := diff(well2_quadmodel_we23, d);
NULL;
# 
NULL;
well3_linear := LinearFit([1, d], dc3d, res_points3p, [d], summarize = embed);
# Model:
# 4602.9667 + 0.34948789*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4602.97;
# 0.00141393;
# 3.25543*10^6;
# 1.95556*10^(-7);
# Parameter 2
# 0.349488;
# 0.000266364;
# 1312.07;
# 0.000485203;
# R-squared:
# 0.999999;
# Adjusted R-squared:
# 0.999999;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 5.99763*10^(-6);
# 5.99763*10^(-6);
# 0.00244901;
# 1;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.00199767;
# -0.00151094;
# 0.000922712;
# 0.00104959;
# 0.00107496;
NULL;
# # Differentiation of the selected model
well3_gradient := diff(well3_linear, d);
# 
# 
NULL;
well4_linear := LinearFit([1, d], dc4d, res_points4p, [d], summarize = embed);
# Model:
# 4335.4083 + 0.28456297*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4335.41;
# 0.143624;
# 30185.8;
# 0.;
# Parameter 2
# 0.284563;
# 0.0130963;
# 21.7285;
# 0.0000265416;
# R-squared:
# 0.991599;
# Adjusted R-squared:
# 0.989499;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.495069;
# 0.123767;
# 0.351806;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.455701;
# -0.338086;
# 0.141652;
# 0.247311;
# 0.252998;
NULL;
NULL;

Std4_lin := LinearFit([1, d], dc4d, res_points4p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std4_lin);
NULL;
NULL;
xstd4_min := min(dc4d) - 0.05*(max(dc4d) - min(dc4d));
xstd4_max := max(dc4d) + 0.05*(max(dc4d) - min(dc4d));
NULL;
NULL;
Sp4_lin := ScatterPlot(dc4d, Std4_lin, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd4_min, 2], [xstd4_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd4_min, -2], [xstd4_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd4_min, 0], [xstd4_max, 0], color = blue, linestyle = dash), view = [xstd4_min .. xstd4_max, -3 .. 3], gridlines);
display(Sp4_lin, DL1A, DL2A, DL3A);

NULL;
NULL;
NULL;
well4_quad := LinearFit([1, d, d^2], dc4d, res_points4p, [d], summarize = embed);
# Model:
# 4335.6958 + 0.26915155*d - 0.0023899431*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4335.70;
# 0.0588097;
# 73724.2;
# 5.55112*10^(-15);
# Parameter 2
# 0.269152;
# 0.00436443;
# 61.6694;
# 9.39401*10^(-6);
# Parameter 3
# -0.00238994;
# 0.000351258;
# -6.80395;
# 0.00649240;
# R-squared:
# 0.999489;
# Adjusted R-squared:
# 0.999148;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0301298;
# 0.0100433;
# 0.100216;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0865983;
# -0.0712585;
# -0.00870867;
# 0.0686253;
# 0.108917;
NULL;
NULL;

Std4_quad := LinearFit([1, d, d^2], dc4d, res_points4p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std4_quad);
NULL;
NULL;
Sp4_quad := ScatterPlot(dc4d, Std4_quad, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
display(Sp4_quad, DL1A, DL2A, DL3A);


NULL;NULL;
# 
res4_quad := LinearFit([1, d, d^2], dc4d, res_points4p, [d], output = residuals);
# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc1d);
min(dc1d);
NULL;
NULL;
NULL;
NULL;
log_trans4 := ln~(abs~(res4_quad));
log_trans4_spread := LinearFit([1, u], dc4d, log_trans4, u, summarize = embed);
# Model:
# -2.8916554 + 0.051085941*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -2.89166;
# 0.0911418;
# -31.7270;
# 5.88252*10^(-6);
# Parameter 2
# 0.0510859;
# 0.00831073;
# 6.14698;
# 0.00355235;
# R-squared:
# 0.904273;
# Adjusted R-squared:
# 0.880341;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.199364;
# 0.0498409;
# 0.223251;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.252697;
# -0.115333;
# -0.0619592;
# 0.211994;
# 0.273013;
PA41_quad := plot(exp(log_trans4_spread), u = min(dc4d) .. max(dc4d), color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;
NULL;

eq42_quad := LinearFit([1, u], dc4d, abs~(res4_quad), u, summarize = embed);
# Model:
# 0.064230557 + 0.0024818048*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.0642306;
# 0.00623054;
# 10.3090;
# 0.000499487;
# Parameter 2
# 0.00248180;
# 0.000568130;
# 4.36837;
# 0.0119833;
# R-squared:
# 0.826710;
# Adjusted R-squared:
# 0.783387;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.000931672;
# 0.000232918;
# 0.0152617;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0122909;
# -0.0115987;
# -0.00291160;
# 0.00888845;
# 0.0219487;
PA42_quad := plot(eq42_quad, u = min(dc4d) .. max(dc4d), color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;


NULL;
NULL;
min_xview4_quad := min(dc4d) - 0.05*(max(dc4d) - min(dc4d));
max_xview4_quad := max(dc4d) + 0.05*(max(dc4d) - min(dc4d));
min_yview4_quad := min(abs~(res4_quad)) - 0.05*(max(abs~(res4_quad)) - min(abs~(res4_quad)));
max_yview4_quad := max(abs~(res4_quad)) + 0.05*(max(abs~(res4_quad)) - min(abs~(res4_quad)));
NULL;
NULL;

NULL;
SP_quad4 := ScatterPlot(dc4d, abs~(res4_quad), view = [min_xview4_quad .. max_xview4_quad, min_yview4_quad .. max_yview4_quad]);
display(SP_quad4, PA41_quad, PA42_quad, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 4: Variance Regression from quadratic residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred41 := unapply(exp(log_trans4_spread), u);
reseqpred42 := unapply(eq42_quad, u);
reseqpred41 := reseqpred41~([seq('dc4d[i]', i = 1 .. Dimension(dc4d))]);
reseqpred42 := reseqpred42~([seq('dc4d[i]', i = 1 .. Dimension(dc4d))]);
Wei41 := [seq(1/reseqpred41[i]^2, i = 1 .. Dimension(dc4d))];
Wei42 := [seq(1/reseqpred42[i]^2, i = 1 .. Dimension(dc4d))];
NULL;
NULL;
well4_quadmodel_we41 := LinearFit([1, d, d^2], dc4d, res_points4p, [d], weights = Wei41, summarize = embed);
# Model:
# 4335.6714 + 0.27167556*d - 0.0021553306*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4335.67;
# 0.0363309;
# 119338.;
# 1.33227*10^(-15);
# Parameter 2
# 0.271676;
# 0.00427859;
# 63.4965;
# 8.60664*10^(-6);
# Parameter 3
# -0.00215533;
# 0.000245898;
# -8.76514;
# 0.00312758;
# R-squared:
# 0.923509;
# Adjusted R-squared:
# 0.872516;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.50750;
# 1.50250;
# 1.22577;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.25991;
# -0.855523;
# -0.0397181;
# 1.02698;
# 1.08943;
NULL;
NULL;
well4_quadmodel_we42 := LinearFit([1, d, d^2], dc4d, res_points4p, [d], weights = Wei42, summarize = embed);
# Model:
# 4335.6749 + 0.27062478*d - 0.0022162896*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4335.67;
# 0.0423742;
# 102319.;
# 2.22045*10^(-15);
# Parameter 2
# 0.270625;
# 0.00414586;
# 65.2760;
# 7.92217*10^(-6);
# Parameter 3
# -0.00221629;
# 0.000255051;
# -8.68960;
# 0.00320733;
# R-squared:
# 0.922876;
# Adjusted R-squared:
# 0.871460;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.54483;
# 1.51494;
# 1.23083;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.20494;
# -0.806340;
# -0.111677;
# 1.04043;
# 1.16972;
NULL;
NULL;
NULL;
Std4_quad_we41 := LinearFit([1, d, d^2], dc4d, res_points4p, [d], weights = Wei41, output = internallystandardizedresiduals);
Std4_quad_we42 := LinearFit([1, d, d^2], dc4d, res_points4p, [d], weights = Wei42, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std4_quad_we41);
ShapiroWilkWTest(Std4_quad_we42);
Sp4_quad_we41 := ScatterPlot(dc4d, Std4_quad_we41, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 4: log-absolute-residual variance weights Standardized Residual plot");
Sp4_quad_we42 := ScatterPlot(dc4d, Std4_quad_we42, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 4: linearfit-absolute-residual variance weights Standardized Residual plot");
display(Sp4_quad_we41, DL1A, DL2A, DL3A);
display(Sp4_quad_we42, DL1A, DL2A, DL3A);

NULL;
# # Differentiation of the selected model
well4_gradient := diff(well4_quadmodel_we41, d);
NULL;
NULL;
well5_linear := LinearFit([1, d], dc5d, res_points5p, [d], summarize = embed);
# Model:
# 4398.6250 + 0.32734939*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4398.62;
# 0.292509;
# 15037.5;
# 4.42228*10^(-9);
# Parameter 2
# 0.327349;
# 0.0224136;
# 14.6050;
# 0.00465541;
# R-squared:
# 0.990711;
# Adjusted R-squared:
# 0.986066;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.684494;
# 0.342247;
# 0.585019;
# 2;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.403509;
# -0.394051;
# -0.0872501;
# 0.423135;
# 0.578009;
NULL;
NULL;

Std5_lin := LinearFit([1, d], dc5d, res_points5p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std5_lin);
NULL;
NULL;
xstd5_min := min(dc5d) - 0.05*(max(dc5d) - min(dc5d));
xstd5_max := max(dc5d) + 0.05*(max(dc5d) - min(dc5d));
NULL;
NULL;
Sp5_lin := ScatterPlot(dc5d, Std5_lin, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd5_min, 2], [xstd5_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd5_min, -2], [xstd5_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd5_min, 0], [xstd5_max, 0], color = blue, linestyle = dash), view = [xstd5_min .. xstd5_max, -3 .. 3], gridlines);
display(Sp5_lin, DL1A, DL2A, DL3A);

NULL;

NULL;NULL;
# 
res5_stlin := LinearFit([1, d], dc5d, res_points5p, [d], output = residuals);
# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc1d);
min(dc1d);
NULL;
NULL;
log_trans5 := ln~(abs~(res5_stlin));
log_trans5_spread := LinearFit([1, u], dc5d, log_trans5, u, summarize = embed);
# Model:
# -0.99988754 - 0.0068409864*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -0.999888;
# 0.254098;
# -3.93504;
# 0.0589296;
# Parameter 2
# -0.00684099;
# 0.0194703;
# -0.351355;
# 0.758885;
# R-squared:
# 0.0581366;
# Adjusted R-squared:
# -0.412795;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.516527;
# 0.258263;
# 0.508196;
# 2;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.533165;
# -0.351037;
# 0.0532919;
# 0.333273;
# 0.426581;
PA51_stlin := plot(exp(log_trans5_spread), u = min(dc5d) .. max(dc5d), color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;NULL;
eq52_stlin := LinearFit([1, u], dc5d, abs~(res5_stlin), u, summarize = embed);
# Model:
# 0.39215965 - 0.0022234361*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.392160;
# 0.0908086;
# 4.31853;
# 0.0496599;
# Parameter 2
# -0.00222344;
# 0.00695822;
# -0.319541;
# 0.779606;
# R-squared:
# 0.0485734;
# Adjusted R-squared:
# -0.427140;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0659696;
# 0.0329848;
# 0.181617;
# 2;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.171119;
# -0.122220;
# -0.00327957;
# 0.123313;
# 0.177678;
PA52_stlin := plot(eq52_stlin, u = min(dc5d) .. max(dc5d), color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;
NULL;
NULL;
min_xview5_quad := min(dc5d) - 0.05*(max(dc5d) - min(dc5d));
max_xview5_quad := max(dc5d) + 0.05*(max(dc5d) - min(dc5d));
min_yview5_quad := min(abs~(res5_stlin)) - 0.05*(max(abs~(res5_stlin)) - min(abs~(res5_stlin)));
max_yview5_quad := max(abs~(res5_stlin)) + 0.05*(max(abs~(res5_stlin)) - min(abs~(res5_stlin)));
NULL;
NULL;

NULL;
SP_stlin5 := ScatterPlot(dc5d, abs~(res5_stlin), view = [min_xview5_quad .. max_xview5_quad, min_yview5_quad .. max_yview5_quad]);
display(SP_stlin5, PA51_stlin, PA52_stlin, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 5: Variance Regression from quadratic residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred51 := unapply(exp(log_trans5_spread), u);
reseqpred52 := unapply(eq52_stlin, u);
reseqpred51 := reseqpred51~([seq('dc5d[i]', i = 1 .. Dimension(dc5d))]);
reseqpred52 := reseqpred52~([seq('dc5d[i]', i = 1 .. Dimension(dc5d))]);
Wei51 := [seq(1/reseqpred51[i]^2, i = 1 .. Dimension(dc5d))];
Wei52 := [seq(1/reseqpred52[i]^2, i = 1 .. Dimension(dc5d))];
NULL;
NULL;
well5_quadmodel_we51 := LinearFit([1, d], dc5d, res_points5p, [d], weights = Wei51, summarize = embed);
# Model:
# 4398.6303 + 0.32270563*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4398.63;
# 0.290632;
# 15134.7;
# 4.36567*10^(-9);
# Parameter 2
# 0.322706;
# 0.0227108;
# 14.2093;
# 0.00491632;
# R-squared:
# 0.933330;
# Adjusted R-squared:
# 0.899994;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.91277;
# 2.45639;
# 1.56729;
# 2;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.13245;
# -1.08292;
# -0.177256;
# 1.13364;
# 1.47263;
NULL;
NULL;
well5_quadmodel_we52 := LinearFit([1, d], dc5d, res_points5p, [d], weights = Wei52, summarize = embed);
# Model:
# 4398.6268 + 0.32356276*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4398.63;
# 0.290689;
# 15131.7;
# 4.36741*10^(-9);
# Parameter 2
# 0.323563;
# 0.0226147;
# 14.3076;
# 0.00484951;
# R-squared:
# 0.940671;
# Adjusted R-squared:
# 0.911007;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.37179;
# 2.18590;
# 1.47848;
# 2;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.04666;
# -1.01313;
# -0.178945;
# 1.07278;
# 1.40455;
NULL;
NULL;
NULL;
Std5_quad_we51 := LinearFit([1, d], dc5d, res_points5p, [d], weights = Wei51, output = internallystandardizedresiduals);
Std5_quad_we52 := LinearFit([1, d], dc5d, res_points5p, [d], weights = Wei52, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std5_quad_we51);
ShapiroWilkWTest(Std5_quad_we52);
Sp5_quad_we51 := ScatterPlot(dc5d, Std5_quad_we51, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 5: log-absolute-residual variance weights Standardized Residual plot");
Sp5_quad_we52 := ScatterPlot(dc5d, Std5_quad_we52, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 5: linearfit-absolute-residual variance weights Standardized Residual plot");
display(Sp5_quad_we51, DL1A, DL2A, DL3A);
display(Sp5_quad_we52, DL1A, DL2A, DL3A);
NULL;
NULL;
NULL;
NULL;
well5_quad := LinearFit([1, d, d^2], dc5d, res_points5p, [d], summarize = embed);
# Model:
# 4399.1272 + 0.31650000*d - 0.0029486896*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4399.13;
# 0.101039;
# 43538.8;
# 0.0000146219;
# Parameter 2
# 0.316500;
# 0.00517195;
# 61.1955;
# 0.0104021;
# Parameter 3
# -0.00294869;
# 0.000460120;
# -6.40853;
# 0.0985448;
# R-squared:
# 0.999779;
# Adjusted R-squared:
# 0.999338;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0162707;
# 0.0162707;
# 0.127557;
# 1;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0946042;
# -0.0623012;
# 0.00942723;
# 0.0591588;
# 0.0757498;
NULL;
NULL;

Std5_quad := LinearFit([1, d, d^2], dc5d, res_points5p, [d], output = internallystandardizedresiduals);
NULL;
# # Differentiation of the selected model
well5_gradient := diff(well5_linear, d);
NULL;
NULL;
NULL;
NULL;
well6_linear := LinearFit([1, d], dc6d, res_points6p, [d], summarize = embed);
# Model:
# 4672.2500 + 0.32636555*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.25;
# 0.0946023;
# 49388.3;
# 0.;
# Parameter 2
# 0.326366;
# 0.00409788;
# 79.6426;
# 1.48975*10^(-7);
# R-squared:
# 0.999370;
# Adjusted R-squared:
# 0.999212;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.214790;
# 0.0536976;
# 0.231727;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.300706;
# -0.158204;
# 0.0294836;
# 0.139610;
# 0.258154;
NULL;
NULL;

Std6_lin := LinearFit([1, d], dc6d, res_points6p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std6_lin);
NULL;
NULL;
xstd6_min := min(dc6d) - 0.05*(max(dc6d) - min(dc6d));
xstd6_max := max(dc6d) + 0.05*(max(dc6d) - min(dc6d));
NULL;
NULL;
Sp6_lin := ScatterPlot(dc6d, Std6_lin, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
DL1A := display(line([xstd6_min, 2], [xstd6_max, 2], color = red, linestyle = dash));
DL2A := display(line([xstd6_min, -2], [xstd6_max, -2], color = red, linestyle = dash));
DL3A := display(line([xstd6_min, 0], [xstd6_max, 0], color = blue, linestyle = dash), view = [xstd6_min .. xstd6_max, -3 .. 3], gridlines);
display(Sp6_lin, DL1A, DL2A, DL3A);
NULL;
NULL;
NULL;
res6_lin := LinearFit([1, d], dc6d, res_points6p, [d], output = residuals);
# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc6d);
min(dc6d);
NULL;
NULL;
NULL;
NULL;
log_trans6_lin := ln~(abs~(res6_lin));
log_trans6_lin_spread := LinearFit([1, u], dc6d, log_trans6_lin, u, summarize = embed);
# Model:
# -1.8881455 + 0.016935551*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -1.88815;
# 0.156582;
# -12.0585;
# 0.000271223;
# Parameter 2
# 0.0169356;
# 0.00678266;
# 2.49689;
# 0.0669889;
# R-squared:
# 0.609163;
# Adjusted R-squared:
# 0.511454;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.588432;
# 0.147108;
# 0.383547;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.480966;
# -0.264859;
# 0.0151741;
# 0.222216;
# 0.498755;
PA61_lin := plot(exp(log_trans6_lin_spread), u = min(dc6d) .. max(dc6d), color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;NULL;
eq62_lin := LinearFit([1, u], dc6d, abs~(res6_lin), u, summarize = embed);
# Model:
# 0.17069908 + 0.0029705864*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.170699;
# 0.0221204;
# 7.71681;
# 0.00151803;
# Parameter 2
# 0.00297059;
# 0.000958189;
# 3.10021;
# 0.0362137;
# R-squared:
# 0.706127;
# Adjusted R-squared:
# 0.632658;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0117435;
# 0.00293588;
# 0.0541838;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0566214;
# -0.0447952;
# 0.00136075;
# 0.0317734;
# 0.0692539;
PA62_lin := plot(eq62_lin, u = min(dc6d) .. max(dc6d), color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;


NULL;
NULL;
min_xview6_quad := min(dc6d) - 0.05*(max(dc6d) - min(dc6d));
max_xview6_quad := max(dc6d) + 0.05*(max(dc6d) - min(dc6d));
min_yview6_quad := min(abs~(res6_lin)) - 0.05*(max(abs~(res6_lin)) - min(abs~(res6_lin)));
max_yview6_quad := max(abs~(res6_lin)) + 0.05*(max(abs~(res6_lin)) - min(abs~(res6_lin)));
NULL;
NULL;

NULL;
SP_lin6 := ScatterPlot(dc6d, abs~(res6_lin), view = [min_xview6_quad .. max_xview6_quad, min_yview6_quad .. max_yview6_quad]);
display(SP_lin6, PA61_lin, PA62_lin, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 6: Variance Regression from linear residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred62_lin := unapply(exp(log_trans6_lin_spread), u);
reseqpred63_lin := unapply(eq62_lin, u);
reseqpred62_lin := reseqpred62_lin~([seq('dc6d[i]', i = 1 .. Dimension(dc6d))]);
reseqpred63_lin := reseqpred63_lin~([seq('dc6d[i]', i = 1 .. Dimension(dc6d))]);
Wei62_lin := [seq(1/reseqpred62_lin[i]^2, i = 1 .. Dimension(dc6d))];
Wei63_lin := [seq(1/reseqpred63_lin[i]^2, i = 1 .. Dimension(dc6d))];
NULL;
NULL;
well6_linmodel_we62 := LinearFit([1, d], dc6d, res_points6p, [d], weights = Wei62_lin, summarize = embed);
# Model:
# 4672.2829 + 0.33054725*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.28;
# 0.0772075;
# 60515.9;
# 0.;
# Parameter 2
# 0.330547;
# 0.00323042;
# 102.323;
# 5.46984*10^(-8);
# R-squared:
# 0.985647;
# Adjusted R-squared:
# 0.982059;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.89155;
# 1.22289;
# 1.10584;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.74297;
# -0.611132;
# 0.165658;
# 0.694408;
# 0.960172;
NULL;
NULL;
well6_linmodel_we63 := LinearFit([1, d], dc6d, res_points6p, [d], weights = Wei63_lin, summarize = embed);
# Model:
# 4672.2679 + 0.33038860*d;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.27;
# 0.0801848;
# 58268.8;
# 0.;
# Parameter 2
# 0.330389;
# 0.00313006;
# 105.553;
# 4.83061*10^(-8);
# R-squared:
# 0.986371;
# Adjusted R-squared:
# 0.982964;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 4.64490;
# 1.16122;
# 1.07760;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.67032;
# -0.560403;
# 0.237484;
# 0.718881;
# 0.957681;
NULL;
NULL;
NULL;
Std6_lin_we62 := LinearFit([1, d], dc6d, res_points6p, [d], weights = Wei62_lin, output = internallystandardizedresiduals);
Std6_lin_we63 := LinearFit([1, d], dc6d, res_points6p, [d], weights = Wei63_lin, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std6_lin_we62);
ShapiroWilkWTest(Std6_lin_we63);
Sp6_lin_we62 := ScatterPlot(dc6d, Std6_lin_we62, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 6: log-absolute-residual variance weights Standardized Residual plot");
Sp6_lin_we63 := ScatterPlot(dc6d, Std6_lin_we63, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 6: linearfit-absolute-residual variance weights Standardized Residual plot");
display(Sp6_lin_we62, DL1A, DL2A, DL3A);
display(Sp6_lin_we63, DL1A, DL2A, DL3A);
NULL;
NULL;
NULL;
NULL;
NULL;
well6_quad := LinearFit([1, d, d^2], dc6d, res_points6p, [d], summarize = embed);
# Model:
# 4672.4403 + 0.32769917*d - 0.00035707632*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.44;
# 0.0857876;
# 54465.2;
# 1.37668*10^(-14);
# Parameter 2
# 0.327699;
# 0.00245774;
# 133.334;
# 9.30174*10^(-7);
# Parameter 3
# -0.000357076;
# 0.000122345;
# -2.91859;
# 0.0615663;
# R-squared:
# 0.999836;
# Adjusted R-squared:
# 0.999726;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0559438;
# 0.0186479;
# 0.136557;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0835695;
# -0.0797197;
# -0.0447778;
# 0.0792819;
# 0.182606;
NULL;
NULL;
NULL;

Std6_quad := LinearFit([1, d, d^2], dc6d, res_points6p, [d], output = internallystandardizedresiduals);
ShapiroWilkWTest(Std6_quad);
NULL;
NULL;
Sp6_quad := ScatterPlot(dc6d, Std6_quad, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black);
display(Sp6_quad, DL1A, DL2A, DL3A);


NULL;NULL;
# 
res6_quad := LinearFit([1, d, d^2], dc6d, res_points6p, [d], output = residuals);
# #Error, (in Statistics:-PowerFit) independent values must evaluate to positive numbers
NULL;
NULL;
NULL;
NULL;

NULL;
NULL;
max(dc1d);
min(dc1d);
NULL;
NULL;
NULL;
NULL;
log_trans6 := ln~(abs~(res6_quad));
log_trans6_spread := LinearFit([1, u], dc6d, log_trans6, u, summarize = embed);
# Model:
# -2.6166569 + 0.0090444435*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# -2.61666;
# 0.243617;
# -10.7409;
# 0.000425899;
# Parameter 2
# 0.00904444;
# 0.0105527;
# 0.857071;
# 0.439719;
# R-squared:
# 0.155150;
# Adjusted R-squared:
# -0.0560621;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 1.42438;
# 0.356096;
# 0.596738;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.806738;
# -0.299780;
# 0.0279293;
# 0.307253;
# 0.736327;
PA61_quad := plot(exp(log_trans6_spread), u = min(dc6d) .. max(dc6d), color = red, linestyle = "dashdot", legend = ["logY_fit"]);
NULL;

NULL;NULL;
eq62_quad := LinearFit([1, u], dc6d, abs~(res6_quad), u, summarize = embed);
# Model:
# 0.084164966 + 0.00087824556*u;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 0.0841650;
# 0.0213843;
# 3.93583;
# 0.0170193;
# Parameter 2
# 0.000878246;
# 0.000926302;
# 0.948120;
# 0.396756;
# R-squared:
# 0.183495;
# Adjusted R-squared:
# -0.0206306;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 0.0109749;
# 0.00274373;
# 0.0523806;
# 4;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -0.0466942;
# -0.0331762;
# -0.00802651;
# 0.0193269;
# 0.0809717;
PA62_quad := plot(eq62_quad, u = min(dc6d) .. max(dc6d), color = cyan, linestyle = "longdash", legend = ["Linearfit"]);
NULL;


NULL;
NULL;
min_xview6_quad := min(dc6d) - 0.05*(max(dc6d) - min(dc6d));
max_xview6_quad := max(dc6d) + 0.05*(max(dc6d) - min(dc6d));
min_yview6_quad := min(abs~(res6_quad)) - 0.05*(max(abs~(res6_quad)) - min(abs~(res6_quad)));
max_yview6_quad := max(abs~(res6_quad)) + 0.05*(max(abs~(res6_quad)) - min(abs~(res6_quad)));
NULL;
NULL;

NULL;
SP_quad6 := ScatterPlot(dc6d, abs~(res6_quad), view = [min_xview6_quad .. max_xview6_quad, min_yview6_quad .. max_yview6_quad]);
display(SP_quad6, PA61_quad, PA62_quad, labels = ["Centered TVDSS (ft)", "Absolute residual"], labeldirections = [horizontal, vertical], gridlines, title = "Well 6: Variance Regression from quadratic residuals", legendstyle = [location = right]);
NULL;
NULL;
reseqpred62 := unapply(exp(log_trans6_spread), u);
reseqpred63 := unapply(eq62_quad, u);
reseqpred62 := reseqpred62~([seq('dc6d[i]', i = 1 .. Dimension(dc6d))]);
reseqpred63 := reseqpred63~([seq('dc6d[i]', i = 1 .. Dimension(dc6d))]);
Wei62 := [seq(1/reseqpred62[i]^2, i = 1 .. Dimension(dc6d))];
Wei63 := [seq(1/reseqpred63[i]^2, i = 1 .. Dimension(dc6d))];
NULL;
NULL;
well6_quadmodel_we62 := LinearFit([1, d, d^2], dc6d, res_points6p, [d], weights = Wei62, summarize = embed);
# Model:
# 4672.4117 + 0.32768727*d - 0.00030232433*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.41;
# 0.0768500;
# 60799.2;
# 9.76996*10^(-15);
# Parameter 2
# 0.327687;
# 0.00230356;
# 142.253;
# 7.65973*10^(-7);
# Parameter 3
# -0.000302324;
# 0.000112751;
# -2.68134;
# 0.0749637;
# R-squared:
# 0.975068;
# Adjusted R-squared:
# 0.958446;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 8.49731;
# 2.83244;
# 1.68298;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.23252;
# -1.22030;
# -0.249723;
# 0.891398;
# 2.17003;
NULL;
NULL;
well6_quadmodel_we63 := LinearFit([1, d, d^2], dc6d, res_points6p, [d], weights = Wei63, summarize = embed);
# Model:
# 4672.4075 + 0.32759260*d - 0.00029550434*d^2;
# Coefficients
# Estimate
# Standard Error
# t-value
# P(>|t|)
# Parameter 1
# 4672.41;
# 0.0768772;
# 60777.6;
# 9.76996*10^(-15);
# Parameter 2
# 0.327593;
# 0.00226870;
# 144.397;
# 7.32362*10^(-7);
# Parameter 3
# -0.000295504;
# 0.000110510;
# -2.67400;
# 0.0754331;
# R-squared:
# 0.980677;
# Adjusted R-squared:
# 0.967795;
# Residuals
# Residual Sum of Squares
# Residual Mean Square
# Residual Standard Error
# Degrees of Freedom
# 6.58566;
# 2.19522;
# 1.48163;
# 3;
# Five Point Summary
# Minimum
# First Quartile
# Median
# Third Quartile
# Maximum
# -1.12667;
# -1.08911;
# -0.171117;
# 0.757785;
# 1.90072;
NULL;
NULL;
NULL;
Std6_quad_we62 := LinearFit([1, d, d^2], dc6d, res_points6p, [d], weights = Wei62, output = internallystandardizedresiduals);
Std6_quad_we63 := LinearFit([1, d, d^2], dc6d, res_points6p, [d], weights = Wei63, output = internallystandardizedresiduals);
ShapiroWilkWTest(Std6_quad_we62);
ShapiroWilkWTest(Std6_quad_we63);
Sp6_quad_we62 := ScatterPlot(dc6d, Std6_quad_we62, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 6: log-absolute-residual variance weights Standardized Residual plot");
Sp6_quad_we63 := ScatterPlot(dc6d, Std6_quad_we63, labels = ["Centered TVDSS (ft)", "Standardized Residual"], labeldirections = [horizontal, vertical], symbol = solidcircle, color = black, title = "Well 6: linearfit-absolute-residual variance weights Standardized Residual plot");
display(Sp6_quad_we62, DL1A, DL2A, DL3A);
display(Sp6_quad_we63, DL1A, DL2A, DL3A);
NULL;
NULL;
# # Differentiation of the selected model
well5_gradient := diff(well6_quad, d);
NULL;
NULL;

