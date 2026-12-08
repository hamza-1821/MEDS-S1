#ifndef MEDS_S1_RVTEST_CONFIG_H
#define MEDS_S1_RVTEST_CONFIG_H

/*
 * Import the ACT4-generated configuration header.
 * This provides UDB_MXLEN and the other UDB-derived definitions.
 */
#include_next <rvtest_config.h>

#ifndef UDB_MXLEN
#error "ACT4-generated rvtest_config.h did not define UDB_MXLEN"
#endif

#if UDB_MXLEN != 64
#error "MEDS-S1 configuration requires UDB_MXLEN=64"
#endif

/*
 * MEDS-S1-specific compatibility definitions.
 */
#define RVMODEL_NUM_PMPS 0
#define TIME_CSR_IMPLEMENTED 0

#endif
