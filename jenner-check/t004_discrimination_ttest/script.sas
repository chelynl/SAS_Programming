/* Calculate Discrimination Slope for the models and plot it using proc ttest */
proc logistic data=hw2.insurance_t_bin_FINALMODEL plots(only)=ROC;
	class DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN
			CDBAL_BIN INV_BIN CC_BIN / param=ref;
	model INS(event='1') = DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN
							DDA*IRA MM*DDABAL_BIN DDABAL_BIN*SAVBAL_BIN / clodds=pl clparm=pl;
	title 'Interaction Model for Insurance Product';
	output out=predprobs p=phat;
run;
quit;

proc sort data=predprobs;
	by descending INS;
run;

proc ttest data=predprobs order=data;
	ods select statistics summarypanel;
	class INS;
	var phat;
	title 'Coefficient of Discrimination and Plots';
run;
