/* t002_variable_grouping
 *
 * Source: Workspaces/EMWS1/Varsel/VARSELCODE/G_Satisfaction_Level.sas
 *         Workspaces/EMWS1/Varsel/VARSELCODE/G_Items_Purchased.sas
 *   the Variable Selection node's grouping code for two of this project's
 *   e-commerce inputs. Each block recodes an input into the optimal grouped
 *   level the node found for predicting customer Age.
 *
 * Both grouping blocks below are the project's VARSELCODE, unmodified. A small
 * sample of customer rows (built from the README data dictionary) is fed
 * through them, then PROC FREQ shows how the original levels collapse into the
 * grouped levels.
 */

data customers;
  length Satisfaction_Level $11;
  input Satisfaction_Level $ Items_Purchased;
  label Satisfaction_Level = 'Satisfaction Level'
        Items_Purchased     = 'Items Purchased';
datalines;
Satisfied 9
Neutral 13
Unsatisfied 14
Satisfied 7
Neutral 8
Satisfied 10
Unsatisfied 18
Neutral 12
Satisfied 11
Unsatisfied 21
;
run;

data grouped;
  set customers;

*;
/*----G_Satisfaction_Level begin----*/
length _NORM11 $ 11;
%DMNORMCP( Satisfaction_Level , _NORM11 )
drop _NORM11;
select(_NORM11);
when(' ' ) G_Satisfaction_Level = 1;
when('NEUTRAL' ) G_Satisfaction_Level = 1;
when('SATISFIED' ) G_Satisfaction_Level = 0;
when('UNSATISFIED' ) G_Satisfaction_Level = 1;
otherwise substr(_WARN_, 2, 1) = 'U';
end;
label G_Satisfaction_Level="Grouped Levels for  Satisfaction_Level";
/*----Satisfaction_Level end----*/
*;
/*----G_Items_Purchased begin----*/
length _NORM12 $ 12;
_NORM12 = put( Items_Purchased , BEST12. );
%DMNORMIP( _NORM12 )
drop _NORM12;
select(_NORM12);
when('7' ) G_Items_Purchased = 3;
when('8' ) G_Items_Purchased = 3;
when('9' ) G_Items_Purchased = 4;
when('10' ) G_Items_Purchased = 3;
when('11' ) G_Items_Purchased = 2;
when('12' ) G_Items_Purchased = 2;
when('13' ) G_Items_Purchased = 0;
when('14' ) G_Items_Purchased = 1;
when('15' ) G_Items_Purchased = 1;
when('16' ) G_Items_Purchased = 1;
when('17' ) G_Items_Purchased = 1;
when('18' ) G_Items_Purchased = 0;
when('19' ) G_Items_Purchased = 1;
when('20' ) G_Items_Purchased = 1;
when('21' ) G_Items_Purchased = 0;
otherwise substr(_WARN_, 2, 1) = 'U';
end;
label G_Items_Purchased="Grouped Levels for  Items_Purchased";
/*----Items_Purchased end----*/
run;

/* How the original levels collapse into the grouped levels the node selected. */
proc freq data=grouped;
  tables Satisfaction_Level * G_Satisfaction_Level / norow nocol nopercent;
  tables Items_Purchased    * G_Items_Purchased    / norow nocol nopercent;
run;
