/* autoexec for t001_tree_score_age
 *
 * options obs=100 keeps the run reproducible on the unlicensed tier.
 *
 * %DMNORMIP is the Enterprise Miner value-normalization macro that the
 * generated scoring code calls before each grouped comparison. In an EM
 * session it ships in sashelp.emmodl; here we provide the equivalent
 * normalizer (uppercase + left-justify) so the score code runs standalone.
 */
options obs=100;

%macro DMNORMIP(var);
  &var = upcase(left(&var));
%mend DMNORMIP;
