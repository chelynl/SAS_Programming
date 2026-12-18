/* Define Macro variables */
%let binary = DDA DIRDEP NSF SAV ATM CD IRA LOC ILS MM MTG SDB MOVED INAREA INV CC HMOWN;
%let ordinal = CASHBK MMCRED CCPURC;
%let nominal = RES BRANCH;
%let continuous = ACCTAGE DDABAL DEP DEPAMT CHECKS NSFAMT PHONE TELLER SAVBAL ATMAMT 
					POSAMT CDBAL IRABAL LOCBAL INVBAL ILSBAL MMBAL MTGBAL CCBAL INCOME
					LORES HMVAL AGE CRSCORE;

/* Look at relationship with all predictor variables with target variable INS - by var type*/
* Binary variables by INS and save chisq table as dataset MH_B, relrisk (for odds ratios) table as dataset OR;
proc freq data=hw.insurance_t nlevels;
	tables (&binary)*INS / chisq relrisk;
	ods output ChiSq=MH_B RelativeRisks=OR;
run;
quit;

* Since we're dealing with binary variables, only show Mantel-Haenszel Chi-Square Test results;
data MH_B;
	set MH_B;
	if Statistic ne "Mantel-Haenszel Chi-Square" then delete;
run;

proc sort data=MH_B;
	by Prob; *Prob is variable name for p-value in the table;
run;

proc print data=MH_B;
run;

* Do the same for OR table since all we care about is odds ratios for binary variables;
data OR;
	set OR;
	if Statistic ne "Odds Ratio" then delete;
	if Value < 1 then OR = 1/Value; else OR = Value;
run;

proc sort data=OR;
	by descending OR;
run;

proc print data=OR;
run;

