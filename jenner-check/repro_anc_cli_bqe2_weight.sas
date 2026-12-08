/* Simulated rows (n=80) with the variable names and the statements of section 6.1.
   anc_cli_bqe2 is built in section 4.2 with two levels: "1. inf 22" and "2. sup 22". */
data demo;
  do i = 1 to 80;
    if mod(i, 4) = 0 then anc_cli_bqe2 = "1. inf 22";
    else anc_cli_bqe2 = "2. sup 22";
    output;
  end;
run;

data before;
  set demo;
  /* as written in the script */
  if anc_cli_bqe2 = "1. sup 83" then weight_anc_cli_bqe2 = 0.0420898486;
  else weight_anc_cli_bqe2 = 0;
  prediction = sum(weight_anc_cli_bqe2) * 1000;
run;

data after;
  set demo;
  /* level that carries the coefficient against the reference "1. inf 22" */
  if anc_cli_bqe2 = "2. sup 22" then weight_anc_cli_bqe2 = 0.0420898486;
  else weight_anc_cli_bqe2 = 0;
  prediction = sum(weight_anc_cli_bqe2) * 1000;
run;

title "Before: condition = '1. sup 83'";
proc means data=before n sum mean;
  var weight_anc_cli_bqe2 prediction;
run;

title "After: condition = '2. sup 22'";
proc means data=after n sum mean;
  var weight_anc_cli_bqe2 prediction;
run;
