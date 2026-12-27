/* FPC's arm-embedded linker script places .init first in .text and
   uses a region named ram when no microcontroller is selected. */
ENTRY(_START)
MEMORY {
  ram (rwx) : ORIGIN = 0x10000, LENGTH = 0x08000000 - 0x10000
}

/* Reserve the banked exception stacks and the 16 KiB first-level table
   below the SYS stack. The boot image length and XD1 start at 128 MiB. */
SECTIONS {
  __ex_main_top = 0x08000000;
  __ex_irq_top = __ex_main_top - 0x100000;
  __ex_svc_top = __ex_irq_top - 0x10000;
  __ex_abort_top = __ex_svc_top - 0x1000;
  __ex_undefined_top = __ex_abort_top - 0x1000;
  __ex_translation = ((__ex_undefined_top - 0x1000) & ~0x3fff) - 0x4000;
  __ex_heap_limit = __ex_translation;
  ASSERT(_bss_end + 0x100000 <= __ex_heap_limit, "Not enough space for Excelsior heap")
  ASSERT(_START == 0x10000 && _START == _text_start, "Invalid QEMU reset vector")
} INSERT AFTER .bss;
