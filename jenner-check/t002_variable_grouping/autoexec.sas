/* autoexec for t002_variable_grouping
 *
 * options obs=100 keeps the run reproducible on the unlicensed tier.
 *
 * %DMNORMCP / %DMNORMIP are the Enterprise Miner value-normalization macros
 * the generated grouping code calls before each comparison. In an EM session
 * they ship in sashelp.emmodl; here we provide the equivalent normalizer
 * (uppercase + left-justify) so the grouping code runs standalone.
 */
options obs=100;

%macro DMNORMCP(src, dst);
  &dst = upcase(left(&src));
%mend DMNORMCP;

%macro DMNORMIP(var);
  &var = upcase(left(&var));
%mend DMNORMIP;
