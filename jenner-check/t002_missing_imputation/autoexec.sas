/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course datasets hw2.insurance_t_bin / hw2.insurance_t_bin_FINALMODEL / hw2.insurance_v_bin
   (the bank's binned insurance data): every predictor is categorical, as the script's header comment describes */
libname hw2 ".";
%macro mk(ds, n, seed);
data &ds;
	call streaminit(&seed);
	do i = 1 to &n;
		INS = (rand('uniform') < 0.40);
		DDA = (rand('uniform') < 0.65 - 0.15*INS);
		NSF = (rand('uniform') < 0.40 + 0.10*INS);
		IRA = (rand('uniform') < 0.35 + 0.20*INS);
		ILS = (rand('uniform') < 0.45);
		MM  = (rand('uniform') < 0.35 + 0.15*INS);
		BRANCH = 'B' || put(1 + floor(rand('uniform')*2), 1.);
		DDABAL_BIN = 'D' || put(1 + (rand('uniform') < 0.4 + 0.3*INS), 1.);
		CHECKS_BIN = 'C' || put(1 + (rand('uniform') < 0.5), 1.);
		TELLER_BIN = 'T' || put(1 + (rand('uniform') < 0.5), 1.);
		SAVBAL_BIN = 'S' || put(1 + (rand('uniform') < 0.4 + 0.2*INS), 1.);
		ATMAMT_BIN = 'A' || put(1 + (rand('uniform') < 0.5), 1.);
		CDBAL_BIN  = 'K' || put(1 + (rand('uniform') < 0.3 + 0.1*INS), 1.);
		INV = (rand('uniform') < 0.5);
		CC  = (rand('uniform') < 0.5);
		if rand('uniform') < 0.15 then INV = .;
		if rand('uniform') < 0.15 then CC = .;
		INV_BIN = put(INV, 4.); if INV = . then INV_BIN = 'MISS';
		CC_BIN  = put(CC, 4.);  if CC = . then CC_BIN = 'MISS';
		HMOWN = (rand('uniform') < 0.6); CCPURC = floor(rand('uniform')*3);
		drop i;
		output;
	end;
run;
%mend;
%mk(hw2.insurance_t_bin_FINALMODEL, 100, 11);
%mk(hw2.insurance_v_bin, 100, 12);

/* the imputation step reads the binned table, so expose the stand-in under that name */
data hw2.insurance_t_bin; set hw2.insurance_t_bin_FINALMODEL; run;
