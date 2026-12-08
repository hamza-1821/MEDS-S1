/* MEDS-S1 ACT4 direct-RAM execution memory map. */
RAM_ORIGIN = 0x80000000;
RAM_LENGTH = 0x40000000; /* 1 GiB, matching MEDS-S1 DRAM. */
TEST_BASE  = RAM_ORIGIN;
NUM_HARTS  = 1;

/* Keep the test image inside one aligned RV64 1-GiB superpage. */
ASSERT((RAM_ORIGIN & 0x3fffffff) == 0,
       "RAM_ORIGIN must be 1-GiB aligned for RV64 ACT images");
ASSERT((TEST_BASE & 0x3fffffff) == 0,
       "TEST_BASE must be 1-GiB aligned for RV64 ACT images");

STACK_SIZE = 0x20000;
OUTPUT_ARCH("riscv")
ENTRY(rvtest_entry_point)

MEMORY
{
  ram (rwx) : ORIGIN = RAM_ORIGIN, LENGTH = RAM_LENGTH
}

PROVIDE(__stack_size = STACK_SIZE);
PROVIDE(__num_harts = NUM_HARTS);

SECTIONS
{
  ASSERT(TEST_BASE >= ORIGIN(ram) &&
         TEST_BASE < ORIGIN(ram) + LENGTH(ram),
         "TEST_BASE is outside the ACT RAM region")

  .text.init TEST_BASE :
  {
    KEEP(*(.text.init))
  } > ram

  .text.rvtest . :
  {
    *(.text.rvtest)
    *(.text.rvtest.*)
  } > ram

  . = ALIGN(0x4000);
  .rodata . :
  {
    *(.rodata)
    *(.rodata.*)
    *(.srodata)
    *(.srodata.*)
  } > ram

  .data . :
  {
    *(.data)
    *(.data.*)
    *(.sdata)
    *(.sdata.*)
    /* ACT tohost/fromhost symbols must be in the test's writable data. */
    *(.tohost)
    *(.tohost.*)
  } > ram

  . = ALIGN(16);
  .bss . :
  {
    __bss_start = .;
    *(.sbss)
    *(.sbss.*)
    *(.bss)
    *(.bss.*)
    *(COMMON)
    . = ALIGN(16);
    __bss_end = .;
  } > ram

  . = ALIGN(16);
  __stack_bottom = .;
  . += __stack_size * __num_harts;
  __stack_top = .;

  /* Must remain after .data/.bss/stack so signature/data addresses agree. */
  . = ALIGN(0x1000);
  .text.rvmodel . :
  {
    *(.text.rvmodel)
    *(.text.rvmodel.*)
    *(.text)
    *(.text.*)
  } > ram

  . = ALIGN(0x1000);
  _end = .;
  ASSERT(_end <= ORIGIN(ram) + LENGTH(ram),
         "ACT ELF exceeds MEDS-S1 DRAM; update RAM_LENGTH and Sail memory.regions")
}
