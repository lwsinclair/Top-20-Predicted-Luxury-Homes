options obs=100;

/* %DMNORMIP is a SAS Enterprise Miner input-prep utility macro that the
   exported score code calls to canonicalize a formatted class-level string
   (it left-trims the value in place before the level comparison). The mock
   inputs in this bundle are already clean integer levels, so a left-trim
   stub reproduces EM's behavior exactly for these rows. */
%macro DMNORMIP(var);
   &var = left(&var);
%mend DMNORMIP;
