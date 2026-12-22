/* Sectors 0..5. The configuration store uses sectors 6 and 7 (0x08040000..0x0807FFFF) */
MEMORY
{
  FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 256K
  RAM (xrw)  : ORIGIN = 0x20000000, LENGTH = 128K
}
INCLUDE sections.ld
