/* Comparing ROC Curves for Interaction and Main Effect Models */
proc logistic data=hw2.insurance_t_bin_FINALMODEL plots(only)=ROC;
	class DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN
			CDBAL_BIN INV_BIN CC_BIN / param=ref;
	model INS(event='1') = DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN
							DDA*IRA MM*DDABAL_BIN DDABAL_BIN*SAVBAL_BIN / clodds=pl clparm=pl;
	ROC 'Omit Interactions' DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN;
	ROCCONTRAST / estimate = allpairs;
	title 'Comparing ROC Curves';
run;
quit;
