/* t003_stratified_partition
 *
 * Source: Workspaces/EMWS1/Part/EMTRAINCODE.sas
 *   the SAS Enterprise Miner Data Partition node code for this project. It
 *   builds a stratified TRAIN / VALIDATE / TEST split of the imported customer
 *   data, stratifying on Discount_Applied so each partition keeps the same
 *   discount mix.
 *
 * The partition code below is the project's EMTRAINCODE.sas, unmodified: a
 * PROC FREQ to read the stratum levels, a PROC SORT, then a seeded
 * (call ranuni, _seed_ 12345) multi-output DATA step that routes each record
 * to a partition. The only thing added is a small sample of imported data
 * (built from the README data dictionary) for the node to partition, plus
 * PROC PRINTs of the three partitions.
 */

/* Imported customer sample for the node to partition. */
data EMWS1.FIMPORT_train;
  length Discount_Applied $5;
  input Discount_Applied $ Total_Spend Age;
  label Total_Spend = 'Total Spend'
        Discount_Applied = 'Discount Applied';
datalines;
TRUE 1120.2 25
FALSE 780.5 38
TRUE 510.0 32
FALSE 640.0 41
TRUE 980.0 29
FALSE 455.7 36
TRUE 1300.0 31
FALSE 720.0 44
TRUE 860.0 27
FALSE 590.0 39
;
run;

*------------------------------------------------------------*;
* Part: Retrieving stratification variable(s) levels;
*------------------------------------------------------------*;
proc freq data=EMWS1.FIMPORT_train noprint;
table
Discount_Applied
/out=WORK.Part_FREQ(drop=percent);
run;
proc sort data=WORK.Part_FREQ;
by descending count;
run;
* Part: Retrieving levels that meet minimum requirement;
data WORK.Part_FREQ2(keep = count);
set WORK.Part_FREQ;
where (.01 * 40 * count) >= 3;
run;
*------------------------------------------------------------*;
* Part: Create stratified partitioning;
*------------------------------------------------------------*;
data
EMWS1.Part_TRAIN(label="")
EMWS1.Part_VALIDATE(label="")
EMWS1.Part_TEST(label="")
;
retain _seed_ 12345;
drop _seed_ _genvalue_;
call ranuni(_seed_, _genvalue_);
label _dataobs_ = "%sysfunc(sasmsg(sashelp.dmine, sample_dataobs_vlabel, NOQUOTE))";
_dataobs_ = _N_;
drop _c00:;
set EMWS1.FIMPORT_train;
if
strip(Discount_Applied) = 'FALSE'
then do;
if (175+1-_C000004)*_genvalue_ <= (70 - _C000001) then do;
_C000001 + 1;
output EMWS1.Part_TRAIN;
end;
else do;
if (175+1-_C000004)*_genvalue_ <= (70 - _C000001 + 53 - _C000002) then do;
_C000002 + 1;
output EMWS1.Part_VALIDATE;
end;
else do;
_C000003 + 1;
output EMWS1.Part_TEST;
end;
end;
_C000004+1;
end;
else if
strip(Discount_Applied) = 'TRUE'
then do;
if (175+1-_C000008)*_genvalue_ <= (70 - _C000005) then do;
_C000005 + 1;
output EMWS1.Part_TRAIN;
end;
else do;
if (175+1-_C000008)*_genvalue_ <= (70 - _C000005 + 53 - _C000006) then do;
_C000006 + 1;
output EMWS1.Part_VALIDATE;
end;
else do;
_C000007 + 1;
output EMWS1.Part_TEST;
end;
end;
_C000008+1;
end;
run;

/* The three stratified partitions the node produced. */
proc print data=EMWS1.Part_TRAIN    label noobs; var Discount_Applied Total_Spend Age; run;
proc print data=EMWS1.Part_VALIDATE label noobs; var Discount_Applied Total_Spend Age; run;
proc print data=EMWS1.Part_TEST     label noobs; var Discount_Applied Total_Spend Age; run;
