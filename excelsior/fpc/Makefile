FPC ?= fpc
PYTHON ?= python3
# Keep variant directories off the main search path: many have identical unit names.
CORE_DIRS = $(shell tr -d '\r' < tools/core.dirs)
CORE = $(addprefix -Fu,$(CORE_DIRS)) $(addprefix -Fi,$(CORE_DIRS))
USER_UNITS = $(addprefix -Fusrc/users/eugene/,abc cds m86 ped.1)
FLAGS = -Mobjfpc -Cr -Co -Ci -gl $(CORE) -FUbuild -FEbuild

.PHONY: test report reference
test: build/testascii build/testmemory build/testsorts
	./build/testascii < tests/ascii.ref
	./build/testmemory
	./build/testsorts

build:
	mkdir -p build

build/testascii: tests/testascii.pas src/sys/pure/exascii.pas runtime/exkronos.pas | build
	$(FPC) $(FLAGS) $<

report: | build
	$(PYTHON) tools/inventory.py

reference: exshell | build
	cmake -S ../../tools/kronos-vm -B build/vm -DKRONOS_NO_TCP=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
	cmake --build build/vm -j 4
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell
	cmp tests/system.ref build/system.vm
	cmp tests/random.ref build/random.vm
	cmp tests/ascii.ref build/ascii.vm
	cmp tests/arrays.ref build/arrays.vm
	cmp tests/formats.ref build/formats.vm
	cmp tests/scheduler.ref build/scheduler.vm
	cmp tests/loader.ref build/loader.vm
	cmp tests/files.ref build/files.vm
	cmp tests/bio.ref build/bio.vm
	cmp tests/args.ref build/args.vm
	cmp tests/users.ref build/users.vm
	cmp tests/ls.ref build/ls.vm
	cmp tests/ls-mx.ref build/ls-mx.vm
	cmp tests/shell.ref build/shell.vm
	cmp tests/session.ref build/session.vm
	cmp tests/shell-lib.ref build/shell-lib.vm
	cmp tests/programs.ref build/programs.vm

build/testmemory: tests/testmemory.pas runtime/exmemory.pas runtime/exkronos.pas | build
	$(FPC) $(FLAGS) $<

build/testsorts: tests/testsorts.pas src/sys/api/exsorts.pas runtime/exkronos.pas | build
	$(FPC) $(FLAGS) $<

.PHONY: xdread
xdread: build/xdread

build/xdread: apps/xdread.pas platform/exxd.pas src/sys/os/exfiletypes.pas src/sys/os/osinodes.pas platform/exxdimage.pas src/sys/os/osblockdevice.pas src/sys/os/osFileSystem.pas src/sys/os/exanonymous.inc $(wildcard src/sys/os/osfs*.inc src/sys/os/osfilesystem*.inc) | build
	$(FPC) $(FLAGS) $<

.PHONY: test-xd
test-xd: xdread report
	$(PYTHON) tests/testxd.py

# Isolate generated units from both src/ and the native build's compiled units.
GEN = build/generated
GENFLAGS = -B -Mobjfpc -Cr -Co -Ci -gl -Fu$(GEN) $(CORE) -FU$(GEN) -FE$(GEN)

.PHONY: generate test-generated
generate: | build
	$(PYTHON) tools/m2pas.py --out $(GEN)

test-generated: generate
	$(PYTHON) tests/testm2pas.py
	$(FPC) $(GENFLAGS) tests/testascii.pas
	./$(GEN)/testascii < tests/ascii.ref
	$(FPC) $(GENFLAGS) tests/testsorts.pas
	./$(GEN)/testsorts
	$(FPC) $(GENFLAGS) -dTEST_HEAP -otestheap tests/testsorts.pas
	./$(GEN)/testheap
	$(FPC) $(GENFLAGS) tests/testdefs.pas
	./$(GEN)/testdefs
	$(FPC) $(GENFLAGS) $(CORE) tests/testrandom.pas
	./$(GEN)/testrandom < tests/random.ref
	$(FPC) $(GENFLAGS) tests/testcollation.pas
	./$(GEN)/testcollation
	$(FPC) $(GENFLAGS) $(CORE) tests/testsystem.pas
	./$(GEN)/testsystem < tests/system.ref
	$(FPC) $(GENFLAGS) tests/testarrays.pas
	./$(GEN)/testarrays < tests/arrays.ref
	$(FPC) $(GENFLAGS) tests/testformats.pas
	./$(GEN)/testformats < tests/formats.ref

KERNEL_DIR ?= build/kernel
.PHONY: test-kernel
test-kernel: test-areas test-oskernel | build
	$(PYTHON) tools/m2pas.py tests/Spin --out $(KERNEL_DIR)
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh $(CORE) -Fu$(KERNEL_DIR) -FU$(KERNEL_DIR) -FE$(KERNEL_DIR) tests/testkernel.pas
	./$(KERNEL_DIR)/testkernel < tests/scheduler.ref

LOADER_DIR ?= build/loader
.PHONY: test-loader
test-loader: test-osloader | build
	$(PYTHON) tools/m2pas.py ../src/sys/pure/Strings --out $(LOADER_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/def/defErrors --out $(LOADER_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/def/defCode --out $(LOADER_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/lib/Statistics --out $(LOADER_DIR)
	$(PYTHON) tools/m2pas.py tests/guest/LoadCount --out $(LOADER_DIR)
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh $(CORE) -Fu$(LOADER_DIR) -FU$(LOADER_DIR) -FE$(LOADER_DIR) tests/testloader.pas
	./$(LOADER_DIR)/testloader < tests/loader.ref

FILES_DIR ?= build/files
FILEFLAGS = -B -Mobjfpc -Cr -Co -Ci -gl $(CORE) -FU$(FILES_DIR)/$@-units -FE$(FILES_DIR)/$@-units

.PHONY: excat exls exshell test-shell test-files file-units
file-units: | build
	mkdir -p $(FILES_DIR)/excat-units $(FILES_DIR)/exls-units $(FILES_DIR)/test-files-units $(FILES_DIR)/exshell-units

# Only the migration audit needs the original Modula sources.
.PHONY: translate-support
translate-support: file-units
	$(PYTHON) tools/m2pas.py ../src/sys/def/defErrors --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/def/defCode --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/lib/Statistics --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py --program ../src/sys/util/major/mkdir.m --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py --program ../src/sys/util/major/echo.m --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py --program ../src/sys/util/major/cat.m --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py --program ../src/sys/util/major/ls.m --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py --program ../src/sys/util/major/du.m --out $(FILES_DIR)
	$(PYTHON) tools/m2pas.py ../src/sys/pure/Strings --out $(FILES_DIR)
	$(PYTHON) tools/port_routines.py --shell --out $(FILES_DIR)
	$(PYTHON) tools/mxprogram.py --out $(FILES_DIR) $(addprefix ../src/sys/util/major/,ascii.m mou.m txc.m unpkr.m dt.m diff.m find.m load.m patch.m tmspo.m rm.m mkfs.m ln.m mv.m chmode.m mknode.m)
	$(PYTHON) tools/sessionpas.py --out $(FILES_DIR)

excat: file-units
	$(FPC) $(FILEFLAGS) apps/excat.pas
	cp $(FILES_DIR)/$@-units/excat $(FILES_DIR)/excat

exls: file-units
	$(FPC) $(FILEFLAGS) apps/exls.pas
	cp $(FILES_DIR)/$@-units/exls $(FILES_DIR)/exls

test-files: excat exls test-osfiles
	$(FPC) $(FILEFLAGS) -gh tests/testfiles.pas
	cp $(FILES_DIR)/$@-units/testfiles $(FILES_DIR)/testfiles
	$(FPC) $(FILEFLAGS) -gh tests/testdirs.pas
	cp $(FILES_DIR)/$@-units/testdirs $(FILES_DIR)/testdirs
	$(PYTHON) tests/testfiles.py $(FILES_DIR)
	$(PYTHON) tests/testlsmx.py $(FILES_DIR)

exshell: file-units
	$(FPC) $(FILEFLAGS) apps/exshell.pas
	cp $(FILES_DIR)/$@-units/exshell $(FILES_DIR)/exshell

test-shell: exshell excat exls
	$(PYTHON) tests/testshell.py $(FILES_DIR)
	$(PYTHON) tests/testsession.py $(FILES_DIR)
	$(PYTHON) tests/testmodules.py $(FILES_DIR)
	$(PYTHON) tests/testmx.py $(FILES_DIR)

.PHONY: test-write
test-write: exshell
	$(PYTHON) tests/testwrite.py $(FILES_DIR)

.PHONY: test-bio
test-bio: exshell
	mkdir -p $(FILES_DIR)/test-bio-units
	$(FPC) $(FILEFLAGS) -gh tests/testxddriver.pas
	cp $(FILES_DIR)/$@-units/testxddriver $(FILES_DIR)/testxddriver
	$(FPC) $(FILEFLAGS) -gh tests/testbio.pas
	cp $(FILES_DIR)/$@-units/testbio $(FILES_DIR)/testbio
	$(FPC) $(FILEFLAGS) -gh tests/testterminal.pas
	cp $(FILES_DIR)/$@-units/testterminal $(FILES_DIR)/testterminal
	$(FPC) $(FILEFLAGS) tests/testhostio.pas
	cp $(FILES_DIR)/$@-units/testhostio $(FILES_DIR)/testhostio
	$(PYTHON) tests/testbio.py $(FILES_DIR)
	$(PYTHON) tests/testhostio.py $(FILES_DIR)

.PHONY: test-runtime-ports
test-runtime-ports: | build
	mkdir -p build/runtime-ports
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh -dEX_RPI_PORTS -Futests/ports $(CORE) -FUbuild/runtime-ports -FEbuild/runtime-ports tests/testruntimeports.pas
	./build/runtime-ports/testruntimeports ../xd/xd1.dsk

.PHONY: test-tasks
test-tasks: file-units
	$(PYTHON) tools/mxprogram.py --out $(FILES_DIR) tests/ServicesProbe.m tests/EnvironmentProbe.m tests/FilesProbe.m tests/ThreadProbe.m tests/TaskProbe.m tests/guest/fileref.m tests/guest/schedref.m tests/fsedge.m tests/execedge.m tests/ioedge.m tests/textedge.m tests/graphedge.m tests/windowedge.m tests/drawedge.m tests/pmedge.m tests/pminput.m
	mkdir -p $(FILES_DIR)/test-tasks-units
	$(FPC) $(FILEFLAGS) -Fu$(FILES_DIR) -gh tests/testtasks.pas
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk > $(FILES_DIR)/args.native
	cmp tests/args.ref $(FILES_DIR)/args.native
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk native
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk fileref > $(FILES_DIR)/fileref.native
	sed 's/^FILE //' $(FILES_DIR)/fileref.native | cmp tests/files.ref -
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk schedref > $(FILES_DIR)/schedref.native
	sed 's/^RUN //' $(FILES_DIR)/schedref.native | cmp tests/scheduler.ref -
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk fsedge > $(FILES_DIR)/fsedge.translated
	$(PYTHON) tests/check_translated_fsedge.py $(FILES_DIR)/fsedge.translated

	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk execedge > $(FILES_DIR)/execedge.out
	sed 's/^XREF //' $(FILES_DIR)/execedge.out | cmp tests/execedge.ref -
	printf '\233IAA' | ./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk ioedge > $(FILES_DIR)/ioedge.out
	sed -n 's/^.*IOREF //p' $(FILES_DIR)/ioedge.out | cmp tests/ioedge.ref -
	printf 'abc\033[D\177Z\n' | ./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk textedge > $(FILES_DIR)/textedge.out
	sed -n 's/^.*TXREF //p' $(FILES_DIR)/textedge.out | cmp tests/textedge.ref -
	./$(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk graphedge > $(FILES_DIR)/graphedge.out
	sed -n 's/^GREF //p' $(FILES_DIR)/graphedge.out | cmp tests/graphedge.ref -
	sed -n 's/^DREF //p' $(FILES_DIR)/graphedge.out | cmp tests/drawedge.ref -
	grep -qx 'Desktop OK' $(FILES_DIR)/graphedge.out
	grep -qx 'Windows OK' $(FILES_DIR)/graphedge.out
	$(PYTHON) tests/testtexteditor.py $(FILES_DIR)/test-tasks-units/testtasks ../xd/xd1.dsk

PORT_DIR ?= build/port
.PHONY: port-all
port-all: test-aot
	$(MAKE) translate-support FILES_DIR=$(PORT_DIR)/support
	$(PYTHON) tools/incmd_api.py $(PORT_DIR)/support/incmd_api.inc
	$(PYTHON) tools/port_batch.py --static --out $(PORT_DIR) --fpc "$(FPC)"
	$(PYTHON) tests/testarchive.py $(PORT_DIR) "$(FPC)"

.PHONY: port-report
ROUTINES = $(PORT_DIR)/routines
.PHONY: port-routines test-routines
port-routines: port-all
	$(PYTHON) tools/port_routines.py --out $(ROUTINES) --fpc "$(FPC)"

test-routines: port-routines
	mkdir -p $(ROUTINES)/tests
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gh -gl -Furuntime -Fusrc/sys/lib -Fusrc/sys/pure $(addprefix -Fu$(ROUTINES)/,lib/BIO.m lib/Terminal.m lib/Keyboard.m lib/StdIO.m lib/tskArgs.m pure/Strings.m graph/BMG.m graph/pmPUP.m) -FU$(ROUTINES)/tests -FE$(ROUTINES)/tests tests/testroutines.pas
	$(ROUTINES)/tests/testroutines

port-report: port-routines
	mkdir -p $(PORT_DIR)/check
	$(FPC) -B -Mobjfpc -Cr -Co -Ci $(CORE) -Fu$(PORT_DIR)/support -Fi$(PORT_DIR)/support -FU$(PORT_DIR)/check -FE$(PORT_DIR)/check tools/checkimports.pas
	cp $(ROUTINES)/routines.csv ../PORT-ROUTINES.csv
	$(PYTHON) tools/port_report.py $(PORT_DIR)/report.csv

.PHONY: test-ports
test-ports:
	mkdir -p $(PORT_DIR)/tests
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gh -gl $(USER_UNITS) $(CORE) -Fi$(PORT_DIR)/tests -FU$(PORT_DIR)/tests -FE$(PORT_DIR)/tests tests/testports.pas
	./$(PORT_DIR)/tests/testports

.PHONY: test-values
test-values:
	mkdir -p $(PORT_DIR)/values
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gh -gl -Furuntime -Fusrc/sys/lib -Fusrc/sys/pure -FU$(PORT_DIR)/values -FE$(PORT_DIR)/values tests/testheap.pas
	$(PORT_DIR)/values/testheap
	$(PYTHON) tools/mxprogram.py --out $(PORT_DIR)/values tests/ValueProbe.m ../src/users/eugene/ns/tt.m
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gh -gl -Furuntime -Fusrc/sys/lib -Fusrc/sys/pure -Fu$(PORT_DIR)/values -FU$(PORT_DIR)/values -FE$(PORT_DIR)/values tests/testvalues.pas
	$(PORT_DIR)/values/testvalues

.PHONY: test-libraries
test-libraries: file-units
	mkdir -p $(FILES_DIR)/test-libraries-units
	$(FPC) $(FILEFLAGS) $(USER_UNITS) -gh tests/testlibraries.pas
	./$(FILES_DIR)/test-libraries-units/testlibraries ../xd/xd1.dsk

AOT_DIR = $(PORT_DIR)/aot
.PHONY: static-shell test-aot check-tree refresh-tree
STATIC_DIRS = -Furuntime/static $(addprefix -Fu,$(shell find src -type d)) -Futests
STATIC_FLAGS = -B -Mobjfpc -dEX_AOT -Cr -Co -Ci -gl $(CORE) -Fi. -FU$(AOT_DIR)/bin -FE$(AOT_DIR)/bin

static-shell:
	mkdir -p $(AOT_DIR)/bin
	$(FPC) $(STATIC_FLAGS) -dEX_STATIC_UNITS -Firuntime/static $(STATIC_DIRS) apps/exshell.pas

.PHONY: test-static-units test-legacy test-compare
test-compare: static-shell
	$(PYTHON) tests/testcompare.py $(AOT_DIR)/bin/exshell build/compare.json $(COMPARE_FLAGS)


test-legacy: static-shell
	mkdir -p build/legacy
	$(FPC) $(FLAGS) -FUbuild/legacy -FEbuild/legacy tests/testlegacyvideo.pas
	./build/legacy/testlegacyvideo
	$(PYTHON) tests/testlegacy.py $(AOT_DIR)/bin/exshell

test-static-units: static-shell test-native-pure test-legacy test-compare
	$(PYTHON) tests/testmx.py $(AOT_DIR)/bin --static
	$(PYTHON) tests/teststaticprobe.py $(AOT_DIR)/bin/exshell --services

# Independent reference build. Never overwrite maintained sources here.
test-aot: exshell
	mkdir -p $(AOT_DIR)/bin
	$(PYTHON) tools/aot_sources.py $(AOT_DIR) $(FILES_DIR)/exshell
	$(PYTHON) tools/aot.py $(AOT_DIR)
	$(FPC) $(STATIC_FLAGS) -Fi$(AOT_DIR) apps/exshell.pas
	$(PYTHON) tests/testaot.py $(AOT_DIR)
	$(PYTHON) tests/testmx.py $(AOT_DIR)/bin --static

check-tree:
	$(PYTHON) tools/source_tree.py $(PORT_DIR)

refresh-tree:
	$(PYTHON) tools/source_tree.py $(PORT_DIR) --write

.PHONY: check-pascal
check-pascal:
	find src runtime platform tests/exaot*.pas -type f -name '*.pas' -print0 | xargs -0 -P4 -n1 sh tools/compile-unit.sh "$(PORT_DIR)/units" "$(FPC)" $(CORE) $(USER_UNITS) $(STATIC_DIRS)

.PHONY: test-native-pure
test-native-pure:
	mkdir -p $(PORT_DIR)/native-pure
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl $(CORE) -Fusrc/sys/cool -FU$(PORT_DIR)/native-pure -FE$(PORT_DIR)/native-pure tests/testnativepure.pas
	./$(PORT_DIR)/native-pure/testnativepure < tests/ascii.ref
	$(FPC) -Mobjfpc -Cr -Co -Ci -gl -Furuntime -FU$(PORT_DIR)/native-pure -FE$(PORT_DIR)/native-pure tests/testguestheap.pas
	./$(PORT_DIR)/native-pure/testguestheap

.PHONY: native-status
native-status:
	$(PYTHON) tools/native_status.py

.PHONY: test-direct
test-direct: check-tree native-status test-ktv
	$(PYTHON) tests/testdirect.py $(AOT_DIR)

XONIX_SRC = src/users/leo/game
XONIX_FLAGS = -Mobjfpc -Cr -Co -Ci -gl -Fu$(XONIX_SRC) -FUbuild/xonix -FEbuild/xonix
SDL2_FLAGS ?= $(addprefix -k,$(shell sdl2-config --libs))

.PHONY: xonix run-xonix test-xonix test-xonix-window
xonix: build/xonix/playxonix

build/xonix/playxonix: apps/playxonix.pas $(XONIX_SRC)/xonix.pas
	mkdir -p build/xonix
	$(FPC) $(XONIX_FLAGS) $(SDL2_FLAGS) $<

run-xonix: xonix
	./build/xonix/playxonix

test-xonix-window: xonix
	./build/xonix/playxonix --smoke

test-xonix: xonix
	$(FPC) $(XONIX_FLAGS) tests/testxonix.pas
	./build/xonix/testxonix
	SDL_VIDEODRIVER=dummy ./build/xonix/playxonix --smoke

.PHONY: typed test-typed
typed:
	$(PYTHON) tools/typed_batch.py --fpc "$(FPC)" "$(if $(SOURCE),$(SOURCE),.)"

test-typed: test-typed-units test-typed-defs
	$(PYTHON) tests/testtyped.py
	$(MAKE) typed SOURCE=users/guest/hello.m
	$(MAKE) typed SOURCE=users/eugene/ns/tt.m
	$(MAKE) typed SOURCE=users/bCad/bcDef.m
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -Furuntime -Fubuild/typed/users/bCad/bcDef.m -FUbuild/typed -FEbuild/typed tests/testtypedrecords.pas
	./build/typed/testtypedrecords

TYPED_SAMPLES = users/eugene/cds/Speed.m users/eugene/cds/brd.m users/eugene/cds/vePbl.m \
                users/eugene/ped.1/genlib.m users/eugene/abc/abcDefs.m sys/net/confignet.m

.PHONY: test-typed-units
test-typed-units:
	@for source in $(TYPED_SAMPLES); do $(PYTHON) tools/typed_batch.py --fpc "$(FPC)" "$$source" || exit 1; done
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -Furuntime $(addprefix -Fubuild/typed/,$(TYPED_SAMPLES)) -FUbuild/typed -FEbuild/typed tests/testtypedunits.pas
	./build/typed/testtypedunits

TYPED_DEFS = users/eugene/abc/abcBuf.m users/eugene/cds/PointsHeap.m \
             users/leo/3d3/Vectors.m users/eugene/m86/inCmd.m

.PHONY: test-typed-defs
test-typed-defs:
	@for source in $(TYPED_DEFS); do $(PYTHON) tools/typed_batch.py --fpc "$(FPC)" "$$source" || exit 1; done
	mkdir -p build/typed/defs-test
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh -Furuntime $(addprefix -Fubuild/typed/,$(TYPED_DEFS)) -FUbuild/typed/defs-test -FEbuild/typed/defs-test tests/testtypeddefs.pas
	./build/typed/defs-test/testtypeddefs

.PHONY: test-areas reference-areas
test-areas: | build
	mkdir -p build/areas
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh -Fuplatform -Fusrc/sys/os -Furuntime -Fusrc/sys/def -FUbuild/areas -FEbuild/areas tests/testareas.pas
	./build/areas/testareas >build/areas/area.out
	cmp tests/area.ref build/areas/area.out

reference-areas: exshell | build
	cmake -S ../../tools/kronos-vm -B build/vm -DKRONOS_NO_TCP=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
	cmake --build build/vm -j 4
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --area
	cmp tests/area.ref build/area.vm
	cmp tests/kernel.ref build/kernel.vm

.PHONY: test-oskernel
test-oskernel: | build
	$(PYTHON) tests/check_oskernel.py
	mkdir -p build/oskernel
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh -Fuplatform -Fusrc/sys/os -Furuntime -Fusrc/sys/def -FUbuild/oskernel -FEbuild/oskernel tests/testoskernel.pas
	./build/oskernel/testoskernel <tests/scheduler.ref
	$(FPC) -Mobjfpc -Cr -Co -Ci -gl -gh -Fuplatform -Fusrc/sys/os -Furuntime -Fusrc/sys/def -FUbuild/oskernel -FEbuild/oskernel tests/auditoskernel.pas
	./build/oskernel/auditoskernel

.PHONY: test-osloader
test-osloader: exshell
	mkdir -p build/osloader
	$(PYTHON) tests/osloader_fixture.py $(FILES_DIR)/exshell
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh $(CORE) -FUbuild/osloader -FEbuild/osloader tests/testosloader.pas
	./build/osloader/testosloader <tests/loader.ref
	cmp tests/loadedge.ref build/osloader/loadedge.out

.PHONY: test-osfiles
test-osfiles: | build
	mkdir -p build/osfiles
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl -gh $(CORE) -FUbuild/osfiles -FEbuild/osfiles tests/testosfiles.pas
	$(PYTHON) tests/testosfiles.py
	$(PYTHON) tests/testosfiles.py --audit

.PHONY: reference-osfiles
reference-osfiles: exshell
	cmake -S ../../tools/kronos-vm -B build/vm -DKRONOS_NO_TCP=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
	cmake --build build/vm -j 4
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --fs
	cmp tests/fs.ref build/fs.vm
	cmp tests/blocks.ref build/blocks.vm
	cmp tests/dirs.ref build/dirs.vm
	cmp tests/mounts.ref build/mounts.vm
	cmp tests/handles.ref build/handles.vm
	cmp tests/newfs.ref build/newfs.vm

BOOT_IMAGE ?= ../xd/xd1.dsk
# Normal host process. Keep the historical static dispatcher out of this build.
.PHONY: hosted test-hosted compare-hosted
hosted: excelsior

compare-hosted: excelsior
	$(PYTHON) tests/testcompare.py build/boot/excelsior build/hosted-compare.json --hosted $(COMPARE_FLAGS)

test-hosted: test-boot test-kernel test-loader test-files test-serviceedge test-tasks test-bio test-libraries test-shell test-net compare-hosted

# Keep the two ARM compilers and their PPUs on separate search paths.
RPI_FPC ?= ppcrossarm
RPI_ARM = -Parm -CpARMV6 -CfVFPV2 -CaEABIHF -CIARM -XParm-none-eabi-
RPI_TARGET = -Sc -Tultibo $(RPI_ARM) -Wp$(RPI_BOARD)
RPI_FLAGS ?=
ifeq ($(filter -dEX_RPI_THREAD_CONTEXT,$(RPI_FLAGS)),)
RPI_APP_LINK = -k-Texapps.ld
endif
RPI_BOARD ?= RPIA
RPI_DIR = build/rpi1/$(RPI_BOARD)
ifneq ($(filter -dEX_BARE_GUI,$(RPI_FLAGS)),)
ifneq ($(filter -dEX_RPI_UART,$(RPI_FLAGS)),)
$(error EX_BARE_GUI conflicts with EX_RPI_UART)
endif
endif
ifeq ($(filter -dEX_RPI_UART,$(RPI_FLAGS)),)
RPI_CAD = -dEX_RPI_CAD -dEX_HOSTED_APPS -Fi. -Fu. \
          -Fu../../../apps -Fu../../../src/users/leo/game $(addprefix -Fu../../../,$(shell find src -type d)) -Fu../../../tests
ifeq ($(filter -dEX_BARE_GUI,$(RPI_FLAGS)),)
RPI_CAD += -dEX_AOT -dEX_STATIC_UNITS
endif
endif
RPI_CORE = $(addprefix -Fu../../../,$(CORE_DIRS)) $(addprefix -Fi../../../,$(CORE_DIRS))

.PHONY: rpi1 rpi1-gui run-rpi1-uart test-rpi1 test-rpi1-sd test-rpi1-context test-rpi1-apps test-rpi1-resources
test-rpi1-sd:
	mkdir -p build/rpi1/sd-host
	$(FPC) $(FLAGS) -FUbuild/rpi1/sd-host -FEbuild/rpi1/sd-host tests/testrpisd.pas
	./build/rpi1/sd-host/testrpisd
	$(FPC) $(FLAGS) -Sa -FUbuild/rpi1/sd-host -FEbuild/rpi1/sd-host tests/testrpirecover.pas
	./build/rpi1/sd-host/testrpirecover

# Host units and ARM units have different ABIs. Only share the generated include.
RPI_SEED_DIR = build/rpi1/seed
RPI_SEED = $(FPC) $(FLAGS) -FU$(RPI_SEED_DIR) -FE$(RPI_SEED_DIR)
test-rpi1-resources:
	mkdir -p build/rpi1/seed
	$(PYTHON) tools/rpi_resources.py build/rpi1/seed
	$(RPI_SEED) -Fibuild/rpi1/seed tools/rpi_seed.pas
	$(PYTHON) tests/test_rpi_seed.py build/rpi1/seed/rpi_seed ../xd/xd1.dsk

test-rpi1: test-rpi1-sd

test-rpi1-apps:
	$(PYTHON) tests/testrpiapps.py
	mkdir -p build/rpi1/host
	$(FPC) $(FLAGS) -Cr -Co -Ci -FUbuild/rpi1/host -FEbuild/rpi1/host tests/testrpiarmformat.pas
	$(PYTHON) tests/test_rpi_arm.py --loader build/rpi1/host/testrpiarmformat
	$(FPC) $(FLAGS) -Fiapps -FUbuild/rpi1/host -FEbuild/rpi1/host tests/testrpiarchive.pas
	$(PYTHON) tests/testrpiarchive.py build/rpi1/host/testrpiarchive
	$(PYTHON) -c 'from pathlib import Path; import sys; sys.path.insert(0,"tools"); import rpi_extra; rpi_extra.build(Path("build/rpi1/host"))'
	$(FPC) $(FLAGS) -Fibuild/rpi1/host -FUbuild/rpi1/host -FEbuild/rpi1/host tests/testrpiextra.pas
	$(PYTHON) tests/test_rpi_extra.py build/rpi1/host/testrpiextra
	$(FPC) $(FLAGS) -FUbuild/rpi1/host -FEbuild/rpi1/host tests/testrpilrk.pas
	$(PYTHON) tests/testrpilrk.py build/rpi1/host/testrpilrk

.PHONY: rpi1-bare test-rpi1-bare run-rpi1-bare rpi1-bare-sd test-rpi1-bare-sd rpi1-bare-gui
RPI_BARE_DIR = build/rpi1/QEMURPIA-bare
RPI_EMBEDDED_DIR = $(abspath build/rpi1/arm-embedded)
RPI_BARE_FLAGS = $(RPI_FLAGS) -dEX_RPI_BARE -dEX_RPI_UART
RPI_BARE_SD_FLAGS = $(RPI_FLAGS) -dEX_RPI_BARE -dEX_BARE_SD
RPI_INSTALL_DIR = build/rpi1/install
RPI_INSTALL = $(RPI_INSTALL_DIR)/rpi_install

# The installer publishes a new image. Stage the copy so that a full disk
# leaves both the original and the previous build intact.
define install-arm-disk
	set -eu; target="$(1)/xd1-arm.dsk"; source="$(BOOT_IMAGE)"; \
	  if test "$$source" -ef "$$target"; then echo "BOOT_IMAGE must differ from $$target" >&2; exit 1; fi; \
	  work=$$(mktemp -d "$(1)/install.XXXXXXXX"); trap 'rm -rf "$$work"' EXIT; \
	  $(if $(RPI_GUI_DISK),$(PYTHON) tools/rpi_grow.py "$$source" "$$work/gui.dsk"; source="$$work/gui.dsk";) \
	  $(if $(2),$(RPI_SEED_DIR)/rpi_seed "$$source" "$$work/seed.dsk"; source="$$work/seed.dsk";) \
	  $(RPI_INSTALL) "$$source" "$$work/programs.dsk" "$(1)/bin-arm"; \
	  mv -f "$$work/programs.dsk" "$$target"
endef

.PHONY: rpi1-bare-apps test-rpi1-bare-apps test-rpi1-bare-gui
rpi1-bare-apps:
	$(MAKE) rpi1-arm-bin RPI_DIR=$(RPI_BARE_DIR)-gui RPI_FLAGS="$(RPI_BARE_SD_FLAGS) -dEX_BARE_GUI"

test-rpi1-bare-apps: rpi1-bare
	$(PYTHON) tests/test_rpi_arm.py $(RPI_BARE_DIR)/bin-arm --compiler "$(RPI_EMBEDDED_DIR)/ppcrossarm" --rtl "$(RPI_EMBEDDED_DIR)/rtl"
	$(PYTHON) tests/test_rpi1_arm.py $(RPI_BARE_DIR)/kernel.qimg "$(BOOT_IMAGE)" $(RPI_INSTALL) $(RPI_BARE_DIR)/bin-arm --compiler "$(RPI_EMBEDDED_DIR)/ppcrossarm" --rtl "$(RPI_EMBEDDED_DIR)/rtl"

test-rpi1-bare-gui: rpi1-bare-gui
	$(PYTHON) tests/test_rpi_arm.py $(RPI_BARE_DIR)-gui/bin-arm
	$(PYTHON) tests/test_rpi_lib.py $(RPI_BARE_DIR)-gui
	$(PYTHON) tests/test_rpi_grow.py $(RPI_BARE_DIR)-gui $(RPI_INSTALL)

rpi1-bare-sd:
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=$(RPI_BARE_DIR)-sd RPI_FLAGS="$(RPI_BARE_SD_FLAGS) -dEX_RPI_UART"
	$(call install-arm-disk,$(RPI_BARE_DIR)-sd)

test-rpi1-bare-sd: rpi1-bare-sd
	$(PYTHON) tests/test_rpi1_bare_sd.py $(RPI_BARE_DIR)-sd/kernel.qimg "$(RPI_BARE_DIR)-sd/xd1-arm.dsk"

rpi1-bare:
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=$(RPI_BARE_DIR) RPI_FLAGS="$(RPI_BARE_FLAGS)"
	$(call install-arm-disk,$(RPI_BARE_DIR))

test-rpi1-bare:
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=$(RPI_BARE_DIR)-test RPI_FLAGS="$(RPI_BARE_FLAGS) -dEX_RPI_TEST_CONTEXT -Fu../../../tests -Fu../../../apps"
	$(call install-arm-disk,$(RPI_BARE_DIR)-test)
	$(PYTHON) tests/test_rpi_sections.py $(RPI_BARE_DIR)-test/excelsior_rpi1.elf
	$(PYTHON) tests/test_rpi1_bare.py $(RPI_BARE_DIR)-test/kernel.qimg "$(RPI_BARE_DIR)-test/xd1-arm.dsk"

run-rpi1-bare: rpi1-bare
	$(PYTHON) tests/test_rpi1_bare.py $(RPI_BARE_DIR)/kernel.qimg "$(RPI_BARE_DIR)/xd1-arm.dsk" --interactive

ifneq ($(filter -dEX_RPI_BARE,$(RPI_FLAGS)),)
ifneq ($(filter -dEX_RPI_THREAD_CONTEXT,$(RPI_FLAGS)),)
$(error EX_RPI_BARE requires application preemption and cannot use EX_RPI_THREAD_CONTEXT)
endif
# Build the standard FPC compiler and RTL once per source tree.
RPI_FPCSRC ?= /usr/share/fpcsrc/3.2.2
RPI_MSG ?= $(firstword $(wildcard $(RPI_FPCSRC)/compiler/msg/errore.msg /usr/lib/*/fpc/3.2.2/msg/errore.msg))
RPI_EMBEDDED = $(RPI_EMBEDDED_DIR)
RPI_FPC = $(RPI_EMBEDDED)/ppcrossarm
RPI_TARGET = -n -Sc -Tembedded $(RPI_ARM) -Fu$(RPI_EMBEDDED)/rtl -Fu../../../platform/bare -k-T../../../platform/bare/memory.ld
.PHONY: rpi1-embedded-rtl rpi1-arm-bin
rpi1: rpi1-arm-bin

rpi1-arm-bin: rpi1-embedded-rtl
	mkdir -p $(RPI_INSTALL_DIR)
	flock $(RPI_INSTALL_DIR)/.lock $(FPC) $(FLAGS) -FU$(RPI_INSTALL_DIR) -FE$(RPI_INSTALL_DIR) tools/rpi_install.pas
	$(PYTHON) tools/rpi_arm.py --output $(RPI_DIR)/bin-arm --compiler "$(RPI_EMBEDDED)/ppcrossarm" --rtl "$(RPI_EMBEDDED)/rtl" $(if $(RPI_CAD),--cad --generated-dir "$(RPI_DIR)")

rpi1-embedded-rtl:
	$(PYTHON) tools/rpi_embedded.py "$(RPI_EMBEDDED)" "$(RPI_FPCSRC)" "$(RPI_MSG)" "$(FPC)" $(RPI_ARM)
endif

rpi1:
	mkdir -p $(RPI_DIR)
ifdef RPI_EMBEDDED
ifneq ($(filter -dEX_BARE_GUI,$(RPI_FLAGS)),)
	$(PYTHON) tools/rpi_hid.py --output $(RPI_DIR) --compiler "$(RPI_EMBEDDED)/ppcrossarm" --rtl "$(RPI_EMBEDDED)/rtl"
endif
endif
ifdef RPI_CAD
ifndef RPI_EMBEDDED
	$(PYTHON) tools/rpi_cad.py $(RPI_DIR)
endif
	$(PYTHON) tools/rpi_resources.py $(RPI_DIR)
endif
ifdef RPI_APP_LINK
	$(PYTHON) tools/rpi_app_sections.py $(RPI_DIR) $(if $(RPI_CAD),--cad)
endif
	cd $(RPI_DIR) && $(RPI_FPC) -B $(RPI_TARGET) $(RPI_APP_LINK) $(if $(filter QEMURPIA,$(RPI_BOARD)),-dEX_QEMU) $(RPI_FLAGS) $(RPI_CAD) $(RPI_CORE) -FU. -FE. ../../../apps/excelsior_rpi1.pas
ifdef RPI_EMBEDDED
	cp $(RPI_DIR)/excelsior_rpi1.bin $(RPI_DIR)/kernel.qimg
endif

ifdef RPI_APP_LINK
	$(PYTHON) tools/rpi_app_sections.py $(RPI_DIR) --patch $(if $(filter QEMURPIA,$(RPI_BOARD)),kernel.qimg,kernel.img) $(if $(RPI_EMBEDDED),--bare)
endif

ifeq ($(RPI_BOARD),QEMURPIA)
ifdef RPI_CAD
ifneq ($(filter -dEX_RPI_THREAD_CONTEXT,$(RPI_FLAGS)),)
	touch $(RPI_DIR)/kernel.qimg.icount
else
	rm -f $(RPI_DIR)/kernel.qimg.icount
endif
endif
endif

# Seed graphical resources only on the stock XD1. Bare disks also need /bin/arm/*.cod.
ifeq ($(BOOT_IMAGE),../xd/xd1.dsk)
ifdef RPI_CAD
RPI_SEED_ARGS = --seed-resources $(RPI_SEED_DIR)/rpi_seed
endif
endif

rpi1-bare-gui: RPI_GUI_DISK = $(RPI_GUI_DIR)/xd1-arm.dsk
rpi1-bare-gui: RPI_SEED_DIR = build/rpi1/seed-bare
rpi1-bare-gui: RPI_GUI_DIR = $(RPI_BARE_DIR)-gui
rpi1-bare-gui: RPI_GUI_FLAGS = $(RPI_BARE_SD_FLAGS) -dEX_BARE_GUI
rpi1-gui: RPI_GUI_DIR = build/rpi1/QEMURPIA
rpi1-gui: RPI_GUI_FLAGS = $(RPI_FLAGS)
rpi1-gui rpi1-bare-gui:
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=$(RPI_GUI_DIR) RPI_FLAGS="$(RPI_GUI_FLAGS)"
ifdef RPI_SEED_ARGS
	mkdir -p $(RPI_SEED_DIR)
	$(RPI_SEED) -Fi$(RPI_GUI_DIR) tools/rpi_seed.pas
endif
	$(if $(RPI_GUI_DISK),$(call install-arm-disk,$(RPI_GUI_DIR),$(RPI_SEED_ARGS)))
	$(PYTHON) tests/test_rpi1.py $(RPI_GUI_DIR)/kernel.qimg "$(or $(RPI_GUI_DISK),$(BOOT_IMAGE))" --prepare-sd $(RPI_GUI_DIR)/sd.img $(if $(RPI_GUI_DISK),,$(RPI_SEED_ARGS))

test-rpi1-context:
ifneq ($(filter -dEX_RPI_THREAD_CONTEXT,$(RPI_FLAGS)),)
	$(error test-rpi1-context requires application preemption)
endif
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=build/rpi1/QEMURPIA-context RPI_FLAGS="$(RPI_FLAGS) -dEX_RPI_UART -dEX_RPI_TEST_CONTEXT -Fu../../../tests -Fu../../../apps"
	$(PYTHON) tests/test_rpi_sections.py build/rpi1/QEMURPIA-context/excelsior_rpi1.elf
	$(PYTHON) tests/test_rpi1.py build/rpi1/QEMURPIA-context/kernel.qimg "$(BOOT_IMAGE)" --test-context

test-rpi1 run-rpi1-uart:
	$(MAKE) rpi1 RPI_BOARD=QEMURPIA RPI_DIR=build/rpi1/QEMURPIA-uart RPI_FLAGS="$(RPI_FLAGS) -dEX_RPI_UART"
	$(PYTHON) tests/test_rpi1.py build/rpi1/QEMURPIA-uart/kernel.qimg "$(BOOT_IMAGE)" $(if $(filter run-rpi1-uart,$@),--interactive)

.PHONY: excelsior run-excelsior
excelsior: | build
	mkdir -p build/boot
	$(FPC) -B $(FLAGS) -FUbuild/boot -FEbuild/boot apps/excelsior.pas

run-excelsior: excelsior
	./build/boot/excelsior "$(BOOT_IMAGE)" --trace

.PHONY: test-boot
test-boot: excelsior
	$(FPC) $(FLAGS) -gh -FUbuild/boot -FEbuild/boot tests/testsystemboot.pas
	./build/boot/testsystemboot ../xd/xd1.dsk
	$(FPC) $(FLAGS) -gh -FUbuild/boot -FEbuild/boot tests/testnativeclock.pas
	./build/boot/testnativeclock
	$(PYTHON) tests/testboot.py

.PHONY: audit-oskernel
audit-oskernel: test-areas test-oskernel

.PHONY: reference-oskernel
reference-oskernel: reference-areas
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --audit
	cmp tests/audit.ref build/audit.vm

.PHONY: audit-osfiles reference-fsedge
audit-osfiles: test-osfiles
	$(PYTHON) tests/check_osfiles.py

reference-fsedge: reference-osfiles
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --fsedge
	cmp tests/fsedge.ref build/fsedge.vm

.PHONY: audit-osloader reference-osloader
audit-osloader: test-loader
	$(PYTHON) tests/check_osloader.py

reference-osloader: exshell
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --loadedge
	cmp tests/loadedge.ref build/loadedge.vm

.PHONY: test-serviceedge reference-serviceedge
test-serviceedge: file-units
	mkdir -p $(FILES_DIR)/test-serviceedge-units
	$(FPC) $(FILEFLAGS) -gh tests/testserviceedge.pas
	./$(FILES_DIR)/test-serviceedge-units/testserviceedge ../xd/xd1.dsk > $(FILES_DIR)/serviceedge.out
	cmp tests/serviceedge.ref $(FILES_DIR)/serviceedge.out

reference-serviceedge: exshell
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --services
	cmp tests/serviceedge.ref build/serviceedge.vm

.PHONY: audit-services
audit-services: test-serviceedge test-boot test-tasks test-bio test-libraries test-shell
	$(PYTHON) tests/check_services.py

.PHONY: reference-execute
reference-execute: exshell
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --execute
	cmp tests/execedge.ref build/execedge.vm

.PHONY: reference-console
reference-console: exshell
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --console
	cmp tests/ioedge.ref build/ioedge.vm

.PHONY: reference-text
reference-text: exshell
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --text
	cmp tests/textedge.ref build/textedge.vm

.PHONY: reference-graphics
reference-graphics: exshell | build
	cmake -S ../../tools/kronos-vm -B build/vm -DKRONOS_NO_TCP=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
	cmake --build build/vm -j 4
	$(PYTHON) tools/vm_reference.py $(FILES_DIR)/exshell --graphics
	cmp tests/graphedge.ref build/graphedge.vm
	cmp tests/drawedge.ref build/drawedge.vm

.PHONY: desktop run-desktop test-desktop
desktop: | build
	mkdir -p build/desktop
	$(FPC) -B -Mobjfpc -Cr -Co -Ci -gl $(CORE) -FUbuild/desktop -FEbuild/desktop $(SDL2_FLAGS) apps/exdesktop.pas

run-desktop: desktop
	./build/desktop/exdesktop

test-desktop: desktop
	SDL_VIDEODRIVER=dummy ./build/desktop/exdesktop --smoke

.PHONY: bcad run-bcad test-bcad
bcad:
	mkdir -p $(AOT_DIR)/bin
	$(FPC) $(filter-out -B,$(STATIC_FLAGS)) -Fu$(AOT_DIR)/bin -dEX_STATIC_UNITS -Firuntime/static $(STATIC_DIRS) $(SDL2_FLAGS) apps/exbcad.pas

BCAD_DIR ?= drawings
run-bcad: bcad
	./$(AOT_DIR)/bin/exbcad ../xd/xd1.dsk ../src/users/bCad --drawings "$(BCAD_DIR)"

test-bcad: bcad
	SDL_VIDEODRIVER=dummy ./$(AOT_DIR)/bin/exbcad ../xd/xd1.dsk ../src/users/bCad --smoke
	$(PYTHON) tests/testbcad.py $(AOT_DIR)/bin/exbcad

.PHONY: test-net
test-net: exshell
	mkdir -p build/net
	$(FPC) $(FLAGS) -FUbuild/net -FEbuild/net tests/testnet.pas
	./build/net/testnet
	$(PYTHON) tests/testnetcommands.py $(FILES_DIR)/exshell

.PHONY: test-ktv
test-ktv:
	mkdir -p build/ktv
	$(FPC) $(FLAGS) -Fusrc/sys/drvws -FUbuild/ktv -FEbuild/ktv tests/testktv.pas
	./build/ktv/testktv

# Source coverage is separate from execution evidence. Build the import
# checker with the hosted search paths, without requiring port-all.
.PHONY: audit-hosted
audit-hosted: test-hosted-apps audit-hosted-units test-boot compare-hosted test-xonix test-static-units
	$(MAKE) test-bcad
	$(PYTHON) tests/testhostedapps.py build/boot/excelsior
	$(PYTHON) tests/testnetcommands.py build/boot/excelsior
	mkdir -p build/hosted-audit
	$(FPC) -B $(FLAGS) -FUbuild/hosted-audit -FEbuild/hosted-audit tools/checkimports.pas
	$(PYTHON) tools/hosted_audit.py

.PHONY: audit-hosted-units
audit-hosted-units:
	mkdir -p build/hosted-audit/units
	$(FPC) -B $(FLAGS) -FUbuild/hosted-audit/units -FEbuild/hosted-audit/units apps/excelsior.pas >build/hosted-audit/units.log || { tail -30 build/hosted-audit/units.log; exit 1; }

.PHONY: hosted-apps run-hosted-apps test-hosted-apps
HOSTED_APPS = build/hosted-apps
hosted-apps:
	$(PYTHON) tools/hosted_apps.py $(HOSTED_APPS)
	$(PYTHON) tools/hosted_ped.py $(HOSTED_APPS)/ped.dsk
	$(FPC) $(FLAGS) -dEX_AOT -dEX_STATIC_UNITS -dEX_HOSTED_APPS -Firuntime/static -Fu$(HOSTED_APPS) $(STATIC_DIRS) -FU$(HOSTED_APPS) -FE$(HOSTED_APPS) apps/excelsior.pas

run-hosted-apps: hosted-apps
	./$(HOSTED_APPS)/excelsior "$(BOOT_IMAGE)" --device xd2=$(HOSTED_APPS)/ped.dsk

test-hosted-apps: $(if $(filter 1,$(PED_GRAPH)),hosted-graph,hosted-apps)
	$(PYTHON) tests/testoptional.py $(HOSTED_APPS) $(if $(filter 1,$(PED_GRAPH)),--ped-graph)

.PHONY: hosted-graph run-hosted-graph test-hosted-graph
GRAPH_APP ?= chess.268.pas
hosted-graph: hosted-apps
	$(FPC) $(FLAGS) -dEX_AOT -dEX_STATIC_UNITS -dEX_HOSTED_APPS -Firuntime/static -Fu$(HOSTED_APPS) $(STATIC_DIRS) -FU$(HOSTED_APPS) -FE$(HOSTED_APPS) $(SDL2_FLAGS) apps/exgraph.pas

run-hosted-graph: hosted-graph
	./$(HOSTED_APPS)/exgraph "$(if $(filter ped.%.pas,$(GRAPH_APP)),$(HOSTED_APPS)/ped.dsk,$(BOOT_IMAGE))" $(GRAPH_APP) $(GRAPH_ARGS)

test-hosted-graph: hosted-graph
	@for app in chess.268.pas chess.479.pas chess.505.pas pf.195.pas pfe.196.pas pwb.271.pas bcad.473.pas; do \
		SDL_VIDEODRIVER=dummy ./$(HOSTED_APPS)/exgraph "$(BOOT_IMAGE)" $$app --smoke || exit 1; \
	done
	SDL_VIDEODRIVER=dummy ./$(HOSTED_APPS)/exgraph "$(BOOT_IMAGE)" fed.536.pas --smoke -n test

.PHONY: ped run-ped test-ped run-ped-classic test-ped-classic route-ped test-ped-all
PED_APP ?= ped.726.pas
PED_DIR = build/ped
PED_DISK ?= $(PED_DIR)/ped.dsk
PED_MDL = ped.731.pas ped.734.pas
PED_PCB = ped.738.pas ped.742.pas ped.746.pas
PED_MODEL ?= mbus
PED_SAVE ?= $(PED_DIR)/edited-$(shell date +%Y%m%d-%H%M%S).dsk

ped:
	mkdir -p $(PED_DIR)
	$(PYTHON) tools/hosted_ped.py $(PED_DIR)/ped.dsk
	$(FPC) $(FLAGS) -FU$(PED_DIR) -FE$(PED_DIR) $(SDL2_FLAGS) apps/exped.pas

.PHONY: run-ve
VE_APP ?= ve.749.pas
VE_MODEL ?= drawing
VE_FLAGS ?= -n
run-ve: hosted-graph
	mkdir -p $(PED_DIR)
	./$(HOSTED_APPS)/exgraph "$(PED_DISK)" "$(VE_APP)" "$(PED_SAVE)" "$(VE_MODEL)" $(VE_FLAGS)

run-ve run-ped-classic check-ped route-ped: PED_DISK = $(HOSTED_APPS)/ped.dsk
run-ped-classic: PED_MODEL = $(if $(filter $(PED_PCB),$(PED_APP)),tt.pcb,mbus.mdl)
run-ped-classic: hosted-graph
	mkdir -p $(PED_DIR)
	./$(HOSTED_APPS)/exgraph "$(PED_DISK)" "$(PED_APP)" "$(PED_SAVE)" $(if $(filter $(PED_MDL) $(PED_PCB),$(PED_APP)),"$(PED_MODEL)")

test-ped-classic: hosted-graph
	$(PYTHON) tests/testpedclassic.py $(HOSTED_APPS)

PED_PASSES ?= 3
.PHONY: check-ped
check-ped: hosted-apps
	$(PYTHON) tools/ped_board.py "$(PED_DISK)" "$(PED_MODEL)"

route-ped: hosted-apps
	mkdir -p $(PED_DIR)
	$(PYTHON) tools/ped_route.py --passes "$(PED_PASSES)" $(HOSTED_APPS)/excelsior "$(BOOT_IMAGE)" "$(PED_DISK)" "$(PED_MODEL)" "$(PED_SAVE)"

.PHONY: test-ped-tools
test-ped-tools: hosted-graph
	$(PYTHON) tests/testpedtools.py $(HOSTED_APPS)

test-ped-all: test-ped test-ped-classic test-ped-tools
	$(PYTHON) tests/testpedroute.py $(PED_DIR) $(HOSTED_APPS) "$(BOOT_IMAGE)"

run-ped: ped
	./$(PED_DIR)/exped "$(PED_DISK)" "$(PED_MODEL)" "$(PED_SAVE)"

test-ped: ped
	$(PYTHON) tests/testped.py $(PED_DIR)

.PHONY: fonts run-fed run-fed-cds run-pf run-pfe run-ted test-fonts
FONT_DISK ?= $(HOSTED_APPS)/fonts.dsk
FONT_SAVE ?= $(HOSTED_APPS)/fonts-$(shell date +%Y%m%d-%H%M%S).dsk
run-fed: FONT_APP ?= fed.795.pas
run-fed: FONT_FILE ?= 6x12.fnt
run-fed-cds: FONT_APP ?= fed.536.pas
run-fed-cds: FONT_FILE ?= ped_c.bmf
run-pf: FONT_APP ?= pf.195.pas
run-pfe: FONT_APP ?= pfe.196.pas
run-pf run-pfe: FONT_FILE ?= main.plf

fonts: hosted-graph
	$(PYTHON) tools/hosted_fonts.py $(HOSTED_APPS)/fonts.dsk

run-fed run-fed-cds run-pf run-pfe: fonts
	./$(HOSTED_APPS)/exgraph "$(FONT_DISK)" $(FONT_APP) --font "$(FONT_SAVE)" "$(FONT_FILE)"

run-ted: hosted-graph
	./$(HOSTED_APPS)/exgraph "$(BOOT_IMAGE)" t.797.pas

test-fonts: hosted-graph
	$(PYTHON) tests/testfonts.py $(HOSTED_APPS)

.PHONY: cad run-cds run-pwb run-cad-shell test-cad
CAD_DISK ?= $(HOSTED_APPS)/cad.dsk
CAD_SAVE ?= $(HOSTED_APPS)/cad-$(shell date +%Y%m%d-%H%M%S).dsk
CDS_APP ?= cds.790.pas
PWB_MODEL ?= t.pwb

cad: hosted-apps
	$(PYTHON) tools/hosted_cad.py $(HOSTED_APPS)/cad.dsk $(HOSTED_APPS)/excelsior "$(BOOT_IMAGE)"

run-cds: cad hosted-graph
	./$(HOSTED_APPS)/exgraph "$(CAD_DISK)" $(CDS_APP) "$(CAD_SAVE)"

run-pwb: cad hosted-graph
	./$(HOSTED_APPS)/exgraph "$(CAD_DISK)" pwb.271.pas --project "$(CAD_SAVE)" $(if $(PWB_MODEL),"$(PWB_MODEL)")

run-cad-shell: cad
	./$(HOSTED_APPS)/excelsior "$(BOOT_IMAGE)" --device "xd2=$(CAD_DISK)" --save-device "$(CAD_SAVE)"

test-cad: hosted-graph
	$(PYTHON) tests/testcad.py $(HOSTED_APPS)

.PHONY: wm run-wm test-wm
WM_DISK ?= $(HOSTED_APPS)/wm.dsk
WM_FILE ?= wm.doc
WM_SAVE ?= $(HOSTED_APPS)/wm-$(shell date +%Y%m%d-%H%M%S).dsk
wm: hosted-apps
	$(PYTHON) tools/hosted_wm.py $(HOSTED_APPS)/wm.dsk
	$(FPC) $(FLAGS) -dEX_AOT -dEX_STATIC_UNITS -dEX_HOSTED_APPS -Firuntime/static -Fu$(HOSTED_APPS) $(STATIC_DIRS) -FU$(HOSTED_APPS) -FE$(HOSTED_APPS) apps/exwm.pas

run-wm: wm
	./$(HOSTED_APPS)/exwm "$(WM_DISK)" "$(WM_SAVE)" "$(WM_FILE)" -b

test-wm: wm
	$(PYTHON) tests/testwm.py $(HOSTED_APPS)

.PHONY: run-robot run-r2 run-piano run-perc run-chess test-games
run-robot: GAME_APP ?= robot.700.pas
run-r2: GAME_APP ?= r2.699.pas
run-piano: GAME_APP ?= piano.799.pas
run-perc: GAME_APP ?= perc.798.pas
run-chess: GAME_APP ?= chess.268.pas
$(HOSTED_APPS)/games.dsk: tools/hosted_games.py
	mkdir -p $(HOSTED_APPS)
	$(PYTHON) tools/hosted_games.py $@
GAME_DISK ?= $(HOSTED_APPS)/games.dsk
run-robot run-r2: hosted-graph $(HOSTED_APPS)/games.dsk
	./$(HOSTED_APPS)/exgraph "$(GAME_DISK)" $(GAME_APP) "$(GAME_SAVE)" $(LEVEL)
run-piano run-perc run-chess: hosted-graph
	./$(HOSTED_APPS)/exgraph "$(BOOT_IMAGE)" $(GAME_APP) $(GAME_ARGS)
test-games: hosted-graph
	$(PYTHON) tests/testgames.py $(HOSTED_APPS)

.PHONY: run-gc11 test-utilities
GC_APP ?= gc11.259.pas
GC_DISK ?= $(BOOT_IMAGE)
GC_MODEL ?= sr71
run-gc11: hosted-graph
	./$(HOSTED_APPS)/exgraph "$(GC_DISK)" $(GC_APP) "$(GC_MODEL)"
test-utilities: hosted-graph
	$(PYTHON) tests/testutilities.py $(HOSTED_APPS)

.PHONY: run-cave run-udav run-lr run-tetris run-te run-archive test-archive
ARCHIVE_DISK ?= $(HOSTED_APPS)/archive.dsk
ARCHIVE_SAVE ?= $(HOSTED_APPS)/archive-$(shell date +%Y%m%d-%H%M%S).dsk

$(HOSTED_APPS)/archive.dsk: tools/hosted_archive.py tools/pyramid.3db ../src/users/eugene/ped/mbus.mdl $(wildcard ../src/users/leo/game/.udav.* ../src/users/misc/box/*.top) ../src/users/misc/box/te.set ../src/users/eugene/abc_new/vvv.abc ../src/users/leo/game/.22 ../src/users/leo/game/lr.dat ../src/users/leo/game/lr.bmf ../src/users/leo/game/tetris.best ../src/fnt/font10.fnt
	mkdir -p $(HOSTED_APPS)
	$(PYTHON) tools/hosted_archive.py "$@"

run-cave: GAME_APP ?= cave.804.pas
run-udav: GAME_APP ?= udav.805.pas
run-lr: GAME_APP ?= lr.810.pas
run-tetris: GAME_APP ?= tetris.811.pas
run-te: GAME_APP ?= te.816.pas
run-cave run-udav run-lr run-tetris run-te: hosted-graph $(HOSTED_APPS)/archive.dsk
	./$(HOSTED_APPS)/exgraph "$(ARCHIVE_DISK)" $(GAME_APP) "$(GAME_SAVE)" $(GAME_ARGS)

run-archive: hosted-apps $(HOSTED_APPS)/archive.dsk
	./$(HOSTED_APPS)/excelsior "$(BOOT_IMAGE)" --device xd2="$(ARCHIVE_DISK)" --save-device "$(ARCHIVE_SAVE)"

test-archive: hosted-graph
	$(PYTHON) tests/testarchiveapps.py $(HOSTED_APPS)

.PHONY: run-orbit run-dpm run-dwnd run-testgraphics0 test-extra
run-orbit: GRAPH_APP = orbit.827.pas
run-dpm: GRAPH_APP = dpm.830.pas
run-dwnd: GRAPH_APP = dwnd.831.pas
run-dwnd: GRAPH_ARGS = $(if $(PAPER),"$(PAPER)")
run-testgraphics0: GRAPH_APP = testgraphics0.840.pas
run-orbit run-dpm run-dwnd run-testgraphics0: run-hosted-graph

test-extra: hosted-graph
	$(PYTHON) tests/testextra.py $(HOSTED_APPS)
