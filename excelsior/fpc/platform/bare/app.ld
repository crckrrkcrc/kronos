/* Only immutable, self-contained ARM code and literals are loadable. */
SECTIONS
{
  . = 0;
  .text : { *(.text .text.*) . = ALIGN(4); }
  .rodata : { *(.rodata .rodata.*) . = ALIGN(4); }
  .data : { *(.data .data.*) }
  .bss : { *(.bss .bss.* COMMON) }
  ASSERT(SIZEOF(.data) == 0 && SIZEOF(.bss) == 0, "ARM application requires writable globals")
}
