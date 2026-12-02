libname act ".";


data act.mais;
input Verse $ Hauteur;
datalines;
A 21.1
A 23.4
A 22.0
A 24.8
A 20.5
A 22.9
A 23.1
B 25.3
B 27.1
B 26.4
B 24.9
B 28.0
B 26.2
B 27.5
;
run;

proc contents data=act.mais; */ Informattion sur les données;
run;

*/ Test de Shapiro sur le Conditions :
	- ;
	
proc univariate data=act.mais Normal;
	var Hauteur;
run;

proc univariate data=act.mais;
	var Hauteur;
	class Verse;
	qqplot Hauteur / Normal(mu=est sigma=est);
run;

*/ Procedure permettant de realiser le test de Student ;

PROC TTEST DATA=act.mais;
	var Hauteur;
	class Verse;
run;
