/* autoexec for t003_stratified_partition
 *
 * options obs=100 keeps the run reproducible on the unlicensed tier.
 *
 * The Partition node's generated code reads and writes datasets in the
 * project's EMWS1 work library. Pointing EMWS1 at the current directory lets
 * those EMWS1.* paths resolve when the step runs standalone.
 */
options obs=100;

libname EMWS1 '.';
