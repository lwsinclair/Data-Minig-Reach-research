/* t001_tree_score_age
 *
 * Source: Workspaces/EMWS1/Tree/EMFLOWSCORE.sas
 *   the SAS Enterprise Miner Decision Tree scoring code for this project's
 *   e-commerce customer model (target = customer Age).
 *
 * The scoring code below is the project's EMFLOWSCORE.sas, unmodified. It
 * reads a customer record (Membership_Type, the grouped City / Items_Purchased
 * / Satisfaction_Level levels produced by the Variable Selection node, and
 * Total_Spend) and assigns the tree _NODE_, the predicted Age (P_Age) and the
 * residual (R_Age).
 *
 * The only thing added here is a small sample of scoring input built from the
 * dataset's documented schema, plus a PROC PRINT to show the scored result.
 */

/* Scoring input: customer attributes plus the grouped levels the upstream
   Variable Selection node feeds into the tree. */
data score_input;
  length Membership_Type $6;
  input Membership_Type $ G_City G_Items_Purchased G_Satisfaction_Level
        Total_Spend Age;
  label G_City                = 'Grouped Levels for  City'
        G_Items_Purchased     = 'Grouped Levels for  Items_Purchased'
        G_Satisfaction_Level  = 'Grouped Levels for  Satisfaction_Level'
        Total_Spend           = 'Total Spend';
datalines;
BRONZE 2 3 0 455.7 36
BRONZE 2 1 1 460.0 38
GOLD 1 3 0 850.0 33
SILVER 0 0 1 1200.0 29
GOLD 0 2 0 1450.0 31
SILVER 0 3 1 1170.6 30
BRONZE 2 2 0 500.0 43
GOLD 1 0 0 320.0 33
;
run;

data scored;
  set score_input;

****************************************************************;
******             DECISION TREE SCORING CODE             ******;
****************************************************************;
 
******         LENGTHS OF NEW CHARACTER VARIABLES         ******;
LENGTH _WARN_  $    4;
 
******              LABELS FOR NEW VARIABLES              ******;
label _NODE_ = 'Node' ;
label _LEAF_ = 'Leaf' ;
label P_Age = 'Predicted: Age' ;
label R_Age = 'Residual: Age' ;
label _WARN_ = 'Warnings' ;
 
 
******      TEMPORARY VARIABLES FOR FORMATTED VALUES      ******;
LENGTH _ARBFMT_6 $      6; DROP _ARBFMT_6;
_ARBFMT_6 = ' '; /* Initialize to avoid warning. */
LENGTH _ARBFMT_12 $     12; DROP _ARBFMT_12;
_ARBFMT_12 = ' '; /* Initialize to avoid warning. */
 
 
******             ASSIGN OBSERVATION TO NODE             ******;
_ARBFMT_6 = PUT( Membership_Type , $6.);
 %DMNORMIP( _ARBFMT_6);
IF _ARBFMT_6 IN ('BRONZE' ) THEN DO;
  _ARBFMT_12 = PUT( G_City , BEST12.);
   %DMNORMIP( _ARBFMT_12);
  IF _ARBFMT_12 IN ('2' ) THEN DO;
    IF  NOT MISSING(Total_Spend ) AND
                     455.7 <= Total_Spend  THEN DO;
      _NODE_  =                   15;
      _LEAF_  =                   18;
      P_Age  =     36.0952380952381;
      END;
    ELSE DO;
      IF  NOT MISSING(Total_Spend ) AND
                      440.85 <= Total_Spend  THEN DO;
        IF  NOT MISSING(Total_Spend ) AND
                        445.75 <= Total_Spend  THEN DO;
          _NODE_  =                   33;
          _LEAF_  =                   17;
          P_Age  =     36.8333333333333;
          END;
        ELSE DO;
          _NODE_  =                   32;
          _LEAF_  =                   16;
          P_Age  =                   38;
          END;
        END;
      ELSE DO;
        IF  NOT MISSING(Total_Spend ) AND
                        435.65 <= Total_Spend  THEN DO;
          _NODE_  =                   31;
          _LEAF_  =                   15;
          P_Age  =                 36.4;
          END;
        ELSE DO;
          _NODE_  =                   30;
          _LEAF_  =                   14;
          P_Age  =     36.9473684210526;
          END;
        END;
      END;
    END;
  ELSE DO;
    IF  NOT MISSING(Total_Spend ) AND
      Total_Spend  <                  498 THEN DO;
      _NODE_  =                   12;
      _LEAF_  =                   11;
      P_Age  =                41.04;
      END;
    ELSE DO;
      IF  NOT MISSING(Total_Spend ) AND
                     518.075 <= Total_Spend  THEN DO;
        _NODE_  =                   23;
        _LEAF_  =                   13;
        P_Age  =     42.1111111111111;
        END;
      ELSE DO;
        _NODE_  =                   22;
        _LEAF_  =                   12;
        P_Age  =                   43;
        END;
      END;
    END;
  END;
ELSE DO;
  _ARBFMT_12 = PUT( G_City , BEST12.);
   %DMNORMIP( _ARBFMT_12);
  IF _ARBFMT_12 IN ('1' ) THEN DO;
    _ARBFMT_12 = PUT( G_Items_Purchased , BEST12.);
     %DMNORMIP( _ARBFMT_12);
    IF _ARBFMT_12 IN ('0' ) THEN DO;
      _NODE_  =                   11;
      _LEAF_  =                   10;
      P_Age  =                   33;
      END;
    ELSE DO;
      IF  NOT MISSING(Total_Spend ) AND
                      800.55 <= Total_Spend  THEN DO;
        _NODE_  =                   21;
        _LEAF_  =                    9;
        P_Age  =                34.96;
        END;
      ELSE DO;
        _NODE_  =                   20;
        _LEAF_  =                    8;
        P_Age  =     33.6538461538461;
        END;
      END;
    END;
  ELSE DO;
    _ARBFMT_12 = PUT( G_Items_Purchased , BEST12.);
     %DMNORMIP( _ARBFMT_12);
    IF _ARBFMT_12 IN ('2' ,'0' ) THEN DO;
      _ARBFMT_12 = PUT( G_Satisfaction_Level , BEST12.);
       %DMNORMIP( _ARBFMT_12);
      IF _ARBFMT_12 IN ('0' ) THEN DO;
        IF  NOT MISSING(Total_Spend ) AND
          Total_Spend  <              1435.15 THEN DO;
          _NODE_  =                   28;
          _LEAF_  =                    5;
          P_Age  =                   29;
          END;
        ELSE DO;
          _NODE_  =                   29;
          _LEAF_  =                    6;
          P_Age  =                   28;
          END;
        END;
      ELSE DO;
        _NODE_  =                   19;
        _LEAF_  =                    7;
        P_Age  =     26.8823529411764;
        END;
      END;
    ELSE DO;
      IF  NOT MISSING(Total_Spend ) AND
                     1170.55 <= Total_Spend  THEN DO;
        _NODE_  =                   17;
        _LEAF_  =                    4;
        P_Age  =                30.14;
        END;
      ELSE DO;
        _ARBFMT_12 = PUT( G_Items_Purchased , BEST12.);
         %DMNORMIP( _ARBFMT_12);
        IF _ARBFMT_12 IN ('3' ) THEN DO;
          _NODE_  =                   27;
          _LEAF_  =                    3;
          P_Age  =                   32;
          END;
        ELSE DO;
          IF  NOT MISSING(Total_Spend ) AND
                         1155.45 <= Total_Spend  THEN DO;
            _NODE_  =                   35;
            _LEAF_  =                    2;
            P_Age  =     31.6923076923077;
            END;
          ELSE DO;
            _NODE_  =                   34;
            _LEAF_  =                    1;
            P_Age  =     30.8181818181818;
            END;
          END;
        END;
      END;
    END;
  END;
 
*****  RESIDUALS R_ *************;
IF MISSING( Age ) THEN R_Age  = .;
ELSE R_Age  = Age  - P_Age ;
 
****************************************************************;
******          END OF DECISION TREE SCORING CODE         ******;
****************************************************************;
 
drop _LEAF_;
run;

/* Show the tree node, predicted Age and residual for each scored customer. */
proc print data=scored label noobs;
  var Membership_Type G_City G_Items_Purchased G_Satisfaction_Level
      Total_Spend Age _NODE_ P_Age R_Age;
run;
