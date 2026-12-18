/* Main Effects model */
proc logistic data=insurance_t_bin plots(only)=(oddsratio);
	class DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN
			CDBAL_BIN INV_BIN CC_BIN / param=ref;
	model INS(event='1') = DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN
							ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN / clodds=pl clparm=pl;
	title "Main Effects Model of Insurance Data";
run;
quit;

/* Forward selection to check for significant 2-way interactions and include 14 main effects variables*/
proc logistic data=insurance_t_bin plots(only)=(oddsratio);
	class DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN
			CDBAL_BIN INV_BIN CC_BIN / param=ref;
	model INS(event='1') = DDA NSF IRA ILS MM BRANCH DDABAL_BIN CHECKS_BIN TELLER_BIN SAVBAL_BIN ATMAMT_BIN CDBAL_BIN INV_BIN CC_BIN 
							DDA|NSF|IRA|ILS|MM|BRANCH|DDABAL_BIN|CHECKS_BIN|TELLER_BIN|SAVBAL_BIN|ATMAMT_BIN|CDBAL_BIN|INV_BIN|CC_BIN @2  
							/ include=14 slentry=0.002 selection=forward clodds=pl clparm=pl;
	title "Modeling Interactions in Insurance Data";
run;
quit;
