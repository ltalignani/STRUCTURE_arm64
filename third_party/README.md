# Third-party sources

The Frontend draws its histograms and curves with JAS (Java Analysis Studio 2,
FreeHEP). The official STRUCTURE archive ships JAS only as precompiled classes,
without sources or licence, and those classes include files under terms
incompatible with the LGPL. This directory replaces them with free sources
built together with the Frontend.

## jas-plotter

- Upstream: JAS(2) Plotter, FreeHEP team. Copyright 2000-2007 CERN, SLAC,
  University of California Santa Cruz.
- Licence: LGPL-2.1 or later (`jas-plotter/COPYING`). The upstream tarball
  ships no licence file; the licence is the one declared by Debian in
  <https://sources.debian.org/data/main/j/jas-plotter/2.2.10+dfsg-1/debian/copyright>.
  `jas/util/encoder/GifEncoder.java` and `ImageEncoder.java` are by
  Jef Poskanzer under a BSD-2-Clause licence (see their headers).
- Source: Debian `jas-plotter_2.2.10+dfsg.orig.tar.gz`,
  sha256 `cbbc4608386af370f910f39be7bc9fb841a932f5412b3bab7260b743475a381b`,
  from <https://deb.debian.org/debian/pool/main/j/jas-plotter/>.
  Debian removed the non-free files from this tarball (the old `tablelayout`
  package, `PnutsLayout`, `XMLCharacterProperties`).
- Kept: `pom.xml`, `src/main/java`, `src/main/resources`. Not kept:
  `src/test`.

Changes from the tarball:

1. `src/main/java/jas/util/xml/XMLCharacterProperties.java` added: LGPL-2.1+
   replacement written by Giovanni Mascellani for Debian (from
   `jas-plotter_2.2.10+dfsg-1.debian.tar.xz`,
   `debian/patches/XMLCharacterProperties.java.diff`).
2. `src/main/java/jas/hist/JASHistPropertyDialog.java`: imports
   `info.clearthought.layout.TableLayout` instead of `tablelayout.TableLayout`.
   The file carries a modification notice.

## tablelayout

- Upstream: TableLayout by Daniel Barbalace (Clearthought), copyright
  2001-2009.
- Licence: Clearthought Software License 2.0 (`tablelayout/LICENSE`, also in
  each source header).
- Source: Debian `libtablelayout-java_20090826.orig.tar.gz`, from
  <https://deb.debian.org/debian/pool/main/libt/libtablelayout-java/>.
- Source files are unmodified (section I of the licence). They were moved
  from `src/org/debian/tablelayout/` to `src/info/clearthought/layout/` to
  match their declared package `info.clearthought.layout`.

## Building

Until the Makefile handles it, build by hand with JDK 17 or later:

```bash
javac --release 17 -encoding ISO-8859-1 -d build/jas $(find third_party -name '*.java')
cp -R third_party/jas-plotter/src/main/resources/. build/jas/
javac --release 17 -encoding ISO-8859-1 -cp build/jas -d build/classes $(git ls-files '*.java')
```
