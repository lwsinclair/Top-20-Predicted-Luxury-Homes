/* -----------------------------------------------------------------
   Variable-role metadata logic, lifted verbatim from
   Stat/CDELTA_TRAIN.sas (SAS Enterprise Miner StatExplore node).
   EM runs this snippet inside a DATA step over the project's
   variable-metadata table to decide which house attributes keep the
   INPUT role and which are dropped. A small metadata table stands in
   for the one EM passes; ROLE and NAME are the columns EM provides.
   ----------------------------------------------------------------- */

data varmeta;
   length NAME $ 32 ROLE $ 10;
   input NAME $ ROLE $;
datalines;
ABOVE_GROUND_LIVING_AREA INPUT
LOT_AREA INPUT
GARAGE_AREA REJECTED
OVERALL_QUALITY INPUT
YEAR_BUILT INPUT
POOL_AREA INPUT
MISC_FEATURE REJECTED
SALE_CONDITION INPUT
FIREPLACES REJECTED
HEATING_QC INPUT
ALLEY INPUT
TOTAL_BSMT_SQR_FT INPUT
;
run;

data roles;
   set varmeta;

if ROLE in('INPUT', 'REJECTED') then do;
if upcase(NAME) in(
'ABOVE_GROUND_LIVING_AREA'
'BLDG_TYPE'
'BSMT_FINISH_SQR_FT'
'BSMT_FINISH_TYPE'
'BSMT_UNFINISH_SQR_FT'
'EXTERIOR_QUALITY'
'FIREPLACES'
'FOUNDATION'
'GARAGE_AREA'
'GARAGE_CARS'
'GARAGE_TYPE'
'HALF_BATH_HOUSE'
'HEATING_QC'
'LOT_AREA'
'LOT_SHAPE'
'NUMBER_BEDROOM_ABOVE_GROUND'
'NUMBER_FULL_BATH_BSMT'
'NUMBER_FULL_BATH_HOUSE'
'NUMBER_ROOM_ABOVE_GROUND'
'OPEN_PORCH_SQR_FT'
'OVERALL_CONDITION'
'OVERALL_QUALITY'
'TOTAL_BSMT_SQR_FT'
'VENEER_AREA_OF_EXTERIOR_WALL'
'WOOD_DECK_SQR_FT'
'YEAR_BUILT'
'YEAR_REMODEL'
'_1ST_FLR_SQR_FT'
'_2ND_FLR_SQR_FT'
) then ROLE='INPUT';
else delete;
end;

run;

proc freq data=roles;
   tables ROLE / nocum;
   title "Variable roles after applying the StatExplore selection rule";
run;

proc print data=roles;
   var NAME ROLE;
   title "Per-variable role assignment";
run;
