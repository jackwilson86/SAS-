/* Lien de la biliothèque ma_bibli */

libname ma_bibli ".";


/* Donnees_emprunteur.xlsx is not bundled: a small inline table with the same columns stands in */
data ma_bibli.donnees_emprunteur;
input Numero_contrat Numero_assure Date_naissance :date9. Profession :$12. Fumeur :$3. Date_ouverture :date9. Montant_pret Taux_pret Mensualite Duree_ini_mois Quotite;
format Date_naissance Date_ouverture date9.;
datalines;
100000000001 1 12JAN1980 CADRE Oui 01MAR2015 250000 0.02 1100 240 1
100000000002 2 03MAY1975 OUVRIER Non 15JUN2016 50000 0.03 480 120 1
100000000003 3 21SEP1982 MEDECIN Non 10JAN2017 120000 0.025 800 180 0.5
100000000004 4 30NOV1968 ENSEIGNANT Oui 05FEB2014 180000 0.02 950 240 1
100000000005 5 14JUL1990 CADRE Non 22AUG2018 65000 0.03 620 120 1
100000000005 5 14JUL1990 CADRE Non 22AUG2018 65000 0.03 620 120 1
100000000006 6 08APR1993 EMPLOYE Oui 02SEP2019 75000 0.028 700 130 1
;
run;

/* A cause d'un problème d'importation, des colonnes se sont ajoutées */
/* On conserve uniquement les variables d'origine avec un keep */

data ma_bibli.donnees_emprunteur;
set ma_bibli.donnees_emprunteur; 
keep Numero_contrat	Numero_assure Date_naissance Profession Fumeur Date_ouverture Montant_pret Taux_pret Mensualite Duree_ini_mois Quotite;
run;


/* On change le format de la variable numero_contrat pour que l'affichage ne soit pas
en écriture scientifique */

data ma_bibli.donnees_emprunteur;
set ma_bibli.donnees_emprunteur;
format numero_contrat numx25.;
run;


/* Réaliser une PROC CONTENTS sur la table Donnees_emprunteur */

proc contents data=ma_bibli.donnees_emprunteur;
run;


/* exercice 1 */

proc sort data=ma_bibli.donnees_emprunteur out=ex_1;
by montant_pret;
run;


/* exercice 2 */

proc sort data=ma_bibli.donnees_emprunteur out=ex_2;
by descending profession descending mensualite;
run;


/* exercice 3 */

proc sort data=ma_bibli.donnees_emprunteur out=ex_3;
by numero_contrat;
run;

data ex_3;
set ex_3;
by numero_contrat;
if first.numero_contrat then compteur=1;
else compteur=0;
run;

data ex_3;
set ex_3;
keep numero_contrat compteur;
run;


/* exercice 4 */

proc means data=ma_bibli.donnees_emprunteur;
var montant_pret;
output out=ex_4;
run;

/* exercice 4 bis */

data ex_4_bis;
set ma_bibli.donnees_emprunteur;
duree_ini_annee=ceil(duree_ini_mois/12);
run;

proc means data=ex_4_bis;
class duree_ini_annee;
var montant_pret;
run;


/* exercice 5 */

/* Avec écriture dans RESULTATS */
proc freq data=ma_bibli.donnees_emprunteur;
table profession;
run;

/* Sans écriture dans RESULTATS et stockage dans une table */
proc freq data=ma_bibli.donnees_emprunteur noprint;
table profession * fumeur / out=ex_5;
run;

