The following direcory contains 2 live scripts (TireDataAnalysis and TireDataAnalysis_EDITED)
1.TireDataAnalysis - original script provided by SAE (for reference)
2.TireDataAnalysis_EDITED - it has interpolated the data(B,C,E) and creates required workspace for further data visualisation

MATLAB DATA
1. lateral_tire_test
2. logitudinal_tire_test

MATLAB CODE
1. basic.m - combined graph before interpolation
2. test.m - elaborated graphs as per P and IA values before interpolation
3. interpolation.m - data visualisation for interpolated data as per P and IA values

PROCEDURE
1. run 'TireDataAnalysis_EDITED' to get interpolated values of B,C,E. 
	change the variable named 'unit'(line 230) to get desired number of data points.
2. run 'test' for visualising predefined graph
3. run 'interpolation' for visualising interpolated data.