/* Logistic Regression Homework 2: Variable Selection and Model Building */

/* Homework 1 uncovered significant and potentially helpful variables. Bank has now strategically
binned ALL variables so all variables now can be treated as categorical variables. Imputation is much 
easier now since we can create a "missing" level for each variable. This also takes care of the assumptions
since they only apply to continuous variables, which we no longer have. */

/* See which variables have missing values */
proc format;
	value $missfmt ' '='Missing' other='Not Missing';
	value missfmt .='Missing' other='Not Missing';
run;

proc freq data=hw2.insurance_t_bin;
	format _CHAR_ $missfmt.;
	tables _CHAR_ / missing missprint nocum nopercent;
	format _NUMERIC_ missfmt.;
	tables _NUMERIC_ / missing missprint nocum nopercent;
run;

/* Variables with missing values: HMOWN, CCPURC, CC, INV */
/* Impute missing values with "MISS" */
data insurance_t_bin;
	set hw2.insurance_t_bin;

	HMOWN_BIN = put(HMOWN, 4.);
	if HMOWN_BIN = . then HMOWN_BIN = 'MISS';

	CC_BIN = put(CC, 4.);
	if CC_BIN = . then CC_BIN = 'MISS';
	
	CCPURC_BIN = put(CCPURC, 4.);
	if CCPURC_BIN = . then CCPURC_BIN = 'MISS';

	INV_BIN = put(INV, 4.);
	if INV_BIN = . then INV_BIN = 'MISS';

run;

* Verify changes with proc freq;
proc freq data = insurance_t_bin;
	table HMOWN_BIN CC_BIN CCPURC_BIN INV_BIN;
run;
quit;
