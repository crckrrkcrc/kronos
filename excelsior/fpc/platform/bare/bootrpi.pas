unit BootRPi;
{$mode objfpc}{$H+}{$goto on}
{$if not defined(CPUARM) or not defined(EMBEDDED) or defined(ULTIBO)}
  {$fatal BootRPi requires the arm-embedded target}
{$endif}
interface
implementation

procedure KernelEntry; external name 'EX_BARE_ENTRY';
procedure KernelIRQ; external name 'EX_BARE_IRQ';
procedure UserSVC; external name 'EX_USER_SVC';
procedure UserFault; external name 'EX_USER_FAULT';

var
  IRQTop: Byte; external name '__ex_irq_top';
  SVCTop: Byte; external name '__ex_svc_top';
  AbortTop: Byte; external name '__ex_abort_top';
  UndefinedTop: Byte; external name '__ex_undefined_top';
  MainTop: Byte; external name '__ex_main_top';
  BssStart: Byte; external name '_bss_start';
  BssEnd: Byte; external name '_bss_end';

{ The image starts with the ARM exception vectors. QEMU loads it at $10000. }
procedure Start; assembler; nostackframe;
label _START;
asm
  .init
  .globl _START
_START:
  b .Lreset
  b UserFault
  b UserSVC
  b UserFault
  b UserFault
  b .Lhalt
  b KernelIRQ
  b .Lhalt
.Lreset:
  cpsid if, #0x13
  ldr sp, .Lsvctop
  cps #0x17
  ldr sp, .Laborttop
  cps #0x1b
  ldr sp, .Lundtop
  cps #0x12
  ldr sp, .Lirqtop
  cps #0x1f
  ldr sp, .Lmaintop
  ldr r0, .Lbase
  mcr p15, #0, r0, cr12, cr0, #0
  mrc p15, #0, r0, cr1, cr0, #0
  bic r0, r0, #0x2000        // use low vectors
  orr r0, r0, #0x400000      // ARMv6 unaligned data access
  mcr p15, #0, r0, cr1, cr0, #0
  mrc p15, #0, r0, cr1, cr0, #2
  orr r0, r0, #0x00f00000    // enable coprocessors 10 and 11
  mcr p15, #0, r0, cr1, cr0, #2
  mov r0, #0
  mcr p15, #0, r0, cr7, cr5, #4
  mov r0, #0x40000000
  fmxr fpexc, r0
  ldr r0, .Lbss
  ldr r1, .Lend
  mov r2, #0
.Lclear:
  cmp r0, r1
  strcc r2, [r0], #4
  bcc .Lclear
  bl KernelEntry
.Lhalt:
  cpsid if
  b .Lhalt
.Lbase:
  .long _START
.Lirqtop:
  .long IRQTop
.Lsvctop:
  .long SVCTop
.Laborttop:
  .long AbortTop
.Lundtop:
  .long UndefinedTop
.Lmaintop:
  .long MainTop
.Lbss:
  .long BssStart
.Lend:
  .long BssEnd
  .text
end;

procedure HaltProc; cdecl; assembler; nostackframe; public name '_haltproc';
asm
  cpsid if
.Lpark:
  b .Lpark
end;
end.
