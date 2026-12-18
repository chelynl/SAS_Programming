/* Validation Data Cleaning to Match Training Data */
data insurance_v_bin;
	set hw2.insurance_v_bin;

	HMOWN_BIN = put(HMOWN, 4.);
	if HMOWN_BIN = . then HMOWN_BIN = 'MISS';

	CC_BIN = put(CC, 4.);
	if CC_BIN = . then CC_BIN = 'MISS';
	
	CCPURC_BIN = put(CCPURC, 4.);
	if CCPURC_BIN = . then CCPURC_BIN = 'MISS';

	INV_BIN = put(INV, 4.);
	if INV_BIN = . then INV_BIN = 'MISS';

run;

/* Validation Data Results - build model with training data and score on validation data */
proc logistic data=hw2.insurance_t_bin_FINALMODEL plots(only)=ROC;
	class DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN
			CDBAL_BIN INV_BIN CC_BIN / param=ref;
	model INS(event='1') = DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN
							DDA*IRA MM*DDABAL_BIN DDABAL_BIN*SAVBAL_BIN / clodds=pl clparm=pl;
	score data = insurance_v_bin fitstat out=scored outroc=roc;
	title 'Interaction Model for Insurance Product';
run;
quit;

/* Using the scored data, assign anything predicted above the threshold ~0.3 as a 1 and 
anything below the threshold as a 0 */
data scored;
	set scored;
	if P_1 >= 0.3 then Pred_class = 1;
	else Pred_class = 0;
run;

/* See frequency count */
proc freq data=scored;
	table INS*Pred_class;
run;
quit;

/* Make Lift Chart on Validation Data */
data work.roc;
	set work.roc;
	cutoff = _PROB_;
	specif = 1 - _1MSPEC_;
	depth = (_POS_ + _FALPOS_)/2124*100;
	precision = _POS_ / (_POS_ + _FALPOS_);
	acc = _POS_ + _NEG_;
	lift = precision/0.3435;
run;

proc sgplot data=work.roc;
	*where 0.005 <= depth <= 0.50;
	series y = lift x = depth;
	refline 1.0 / axis = y;
	title1 "Lift Chart for Validation Data";
	xaxis label = "Depth (%)";
	yaxis label="Lift";
run;
quit;
