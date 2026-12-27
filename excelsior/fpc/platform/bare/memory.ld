/* FPC's arm-embedded linker script places .init first in .text and
   uses a region named ram when no microcontroller is selected. */
ENTRY(_START)
MEMORY {
  ram (rwx) : ORIGIN = 0x10000, LENGTH = 0x08000000 - 0x10000
}

/* The boot image length and XD1 start at 128 MiB. The two banked stacks
   grow downwards into reserved regions above the Pascal heap. */
SECTIONS {
  __ex_main_top = 0x08000000;
  __ex_irq_top = __ex_main_top - 0x100000;
  __ex_heap_limit = __ex_irq_top - 0x10000;
  ASSERT(_bss_end + 0x100000 <= __ex_heap_limit, "Not enough space for Excelsior heap")
  ASSERT(_START == 0x10000 && _START == _text_start, "Invalid QEMU reset vector")
} INSERT AFTER .bss;
