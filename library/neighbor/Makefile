# Makefile — PHYLIP 3.68, macOS ARM64 (Apple Silicon)
# Target: arm64-apple-macos13, compiler: clang
#
# Usage:
#   make            — build the neighbor binary
#   make verify     — check that the binary is arm64
#   make clean      — remove objects and binary

PACKAGE = phylip
VERSION = 3.68

# Output directory (used by Structure Frontend to locate the binary)
EXEDIR = ../exe

# ---------------------------------------------------------------------------
# Compiler — clang, targeting arm64-apple-macos13 as required by this project.
# Do NOT use gcc; do NOT change the target triple.
# ---------------------------------------------------------------------------
CC = clang

TARGET = -target arm64-apple-macos13

# ---------------------------------------------------------------------------
# Flags
#
# -std=c11           : explicit C standard (code uses C99/C11 constructs)
# -O2                : optimise without sacrificing debuggability
# -Wno-deprecated-register  : phylip.c:161 uses `register int ch` (C89 idiom)
# -Wno-macro-redefined      : drawtree.c redefines INFINITY (included by neighbor.c)
# -Wno-implicit-function-declaration : old-style forward refs in PHYLIP
#
# Do NOT add -DX (enables X11 headers not present on ARM64 without XQuartz).
# Do NOT add -DOSX_CARBON (Carbon framework removed from macOS 10.15+).
# ---------------------------------------------------------------------------
CFLAGS = $(TARGET) -std=c11 -O2 \
         -Wno-deprecated-register \
         -Wno-macro-redefined \
         -Wno-implicit-function-declaration \
         -Wno-comment

LIBS = -lm

# ---------------------------------------------------------------------------
# Sources
#
# IMPORTANT: drawtree.c is #include-d textually inside neighbor.c (line 12).
# It must NOT appear as a separate compilation unit — doing so causes
# duplicate symbol errors. Only the four TUs below are compiled.
# ---------------------------------------------------------------------------
OBJS = phylip.o dist.o draw.o draw2.o neighbor.o

PROGS = neighbor

# ---------------------------------------------------------------------------

.PHONY: all verify clean put

all: $(PROGS)

neighbor: $(OBJS)
	$(CC) $(TARGET) $(OBJS) $(LIBS) -o $@

# neighbor.c textually includes drawtree.c — compile as a single TU.
neighbor.o: neighbor.c dist.h phylip.h draw.h drawtree.c
	$(CC) $(CFLAGS) -c neighbor.c -o $@

phylip.o: phylip.c phylip.h
	$(CC) $(CFLAGS) -c phylip.c -o $@

dist.o: dist.c dist.h phylip.h
	$(CC) $(CFLAGS) -c dist.c -o $@

draw.o: draw.c draw.h phylip.h
	$(CC) $(CFLAGS) -c draw.c -o $@

draw2.o: draw2.c draw.h phylip.h
	$(CC) $(CFLAGS) -c draw2.c -o $@

# Confirm the binary is truly arm64 (required by project rules)
verify: neighbor
	file ./neighbor

put: all
	@mkdir -p $(EXEDIR)
	cp $(PROGS) $(EXEDIR)

clean:
	rm -f $(OBJS) $(PROGS)



# ----------------------------------------------------------------------------
#  The following section is used to build a PHYLIP distribution. All sources
#  and other files except the documentation files must be placed in the
#  current directory.  The HTML documentation files must be in folder "doc"
#  within this, the Mac icons in folder "mac", and the Windows icons and
#  resource files must be in folder "icons"
#
#  Usage:
#  	make distdir	- Build the distribution dir phylip-<vers>/
#  	make dist	- Make a tarred and gzipped phylip-<vers>.tar.gz
# ----------------------------------------------------------------------------

DIST_COMMON = phylip.html 

#DOCS= doc/clique.html doc/consense.html doc/contchar.html doc/contml.html \
#      doc/contrast.html doc/discrete.html doc/distance.html doc/dnacomp.html \
#      doc/dnadist.html doc/dnainvar.html doc/dnaml.html doc/dnamlk.html \
#      doc/dnamove.html doc/dnapars.html doc/dnapenny.html doc/dollop.html \
#      doc/dolmove.html doc/dolpenny.html doc/drawgram.html doc/draw.html \
#      doc/drawtree.html doc/factor.html doc/fitch.html doc/gendist.html \
#      doc/kitsch.html doc/main.html doc/mix.html doc/move.html \
#      doc/neighbor.html doc/pars.html doc/penny.html doc/proml.html \
#      doc/promlk.html doc/protdist.html doc/protpars.html doc/restdist.html \
#      doc/restml.html doc/retree.html doc/seqboot.html doc/sequence.html \
#      doc/treedist.html doc/phylip.gif

#SOURCES= COPYRIGHT Makefile Makefile.bcc Makefile.cyg Makefile.msvc \
#	 Makefile.osx compalpha.com linkmac clique.c cons.c consense.c cons.h cont.c \
#	 cont.h contml.c contrast.c disc.c disc.h discrete.c discrete.h dist.c \
#	 dist.h dnacomp.c dnadist.c dnainvar.c dnaml.c dnamlk.c dnamove.c \
#	 dnapars.c dnapenny.c dollo.c dollo.h dollop.c dolmove.c dolpenny.c \
#	 draw2.c draw.c drawgram.c draw.h drawtree.c factor.c fitch.c gendist.c \
#	 interface.c interface.h io.h kitsch.c macface.c macface.h mix.c move.c \
#	 moves.c moves.h neighbor.c newmove.c pars.c penny.c \
#	 phylip.c phylip.h proml.c promlk.c protdist.c protpars.c restdist.c \
#	 restml.c retree.c seqboot.c seq.c seq.h treedist.c wagner.c wagner.h \
#	 mlclock.c mlclock.h printree.c printree.h

#MAC= \
#		Info.plist.in boot.icns clique.icns command.in consense.icns \
#	contml.icns contrast.icns disc.icns dist.icns dna.icns dnacomp.icns \
#	dnadist.icns dnainvar.icns dnaml.icns dnamlk.icns dnamove.icns \
#	dnapars.icns dnapenny.icns dollo.icns dollop.icns dolmove.icns \
#	dolpenny.icns drawgram.icns drawtree.icns factor.icns fitch.icns \
#	gendist.icns kitsch.icns mac.sit mix.icns move.icns neighbor.icns \
#	pars.icns penny.icns proml.icns promlk.icns protdist.icns protein.icns \
#	protpars.icns restdist.icns restml.icns restrict.icns retree.icns \
#	seqboot.icns treedist.icns

#ICONS= 		boot.ico clique.ico clique.rc clique.rcb consense.ico \
#		consense.rc consense.rcb contml.ico contml.rc contml.rcb \
#		contrast.ico contrast.rc contrast.rcb disc.ico dist.ico dna.ico \
#		dnacomp.rc dnacomp.rcb dnadist.rc dnadist.rcb dnainvar.rc \
#		dnainvar.rcb dnaml.rc dnaml.rcb dnamlk.rc dnamlk.rcb dnamove.rc \
#		dnamove.rcb dnapars.rc dnapars.rcb dnapenny.rc dnapenny.rcb \
#		dollo.ico dollop.rc dollop.rcb dolmove.rc dolmove.rcb \
#		dolpenny.rc dolpenny.rcb drawgram.ico drawgram.rc drawgram.rcb \
#		drawtree.ico drawtree.rc drawtree.rcb factor.rc factor.rcb \
#		fitch.rc fitch.rcb gendist.ico gendist.rc gendist.rcb kitsch.rc \
#		kitsch.rcb mix.rc mix.rcb move.rc move.rcb neighbor.rc \
#		neighbor.rcb pars.rc pars.rcb penny.rc penny.rcb proml.rc \
#		proml.rcb promlk.rc promlk.rcb protdist.rc protdist.rcb \
#		protein.ico protpars.rc protpars.rcb restdist.rc restdist.rcb \
#		restml.rc restml.rcb restrict.ico retree.ico retree.rc \
#		retree.rcb seqboot.rc seqboot.rcb treedist.ico treedist.rc \
#		treedist.rcb

FONTS= font1

DISTDIR=$(PACKAGE)-$(VERSION)
dist_SRCDIR=$(DISTDIR)/src
dist_DOCDIR=$(DISTDIR)/doc
dist_EXEDIR=$(DISTDIR)/exe
MACICONDIR=src/mac

SHELL=bash

# We use this target to create a tarred and gzipped distribution of PHYLIP
dist: distdir
	-chmod -R a+r $(DISTDIR)
	tar chozf $(DISTDIR).tar.gz $(DISTDIR)
	-rm -rf $(DISTDIR)

# This target creates the distribution directory
distdir: $(DIST_COMMON) $(DOCS) $(SOURCES)
	-rm -rf $(DISTDIR)
	mkdir $(DISTDIR) && \
	mkdir $(dist_EXEDIR) && \
	mkdir $(dist_DOCDIR) && \
	mkdir $(dist_SRCDIR)
	mkdir $(dist_SRCDIR)/mac
	mkdir $(dist_SRCDIR)/icons
	for i in $(DIST_COMMON) ; do \
	  cp -r $$i $(DISTDIR) ; \
	done
	for i in $(DOCS) ; do \
	  cp -r $$i $(dist_DOCDIR) ; \
	done
	for i in $(SOURCES) ; do \
	  cp -r $$i $(dist_SRCDIR) ; \
	done
	for i in $(MAC) ; do \
	  cp -r mac/$$i $(dist_SRCDIR)/mac ; \
	done
	for i in $(ICONS) ; do \
	  cp -r icons/$$i $(dist_SRCDIR)/icons ; \
	done
	for i in $(FONTS) ; do \
	  cp -r $$i $(dist_SRCDIR) ; \
	done

# This target untars the dist and checks that it can be compiled and remade
distcheck: dist
	-rm -rf $(DISTDIR)
	tar xzf $(DISTDIR).tar.gz
	cd $(DISTDIR)/$(SRCDIR) \
	  && make all
	-rm -rf $(DISTDIR)
	@echo "$(DISTDIR).tar.gz is ready for distribution"

# Makefile
