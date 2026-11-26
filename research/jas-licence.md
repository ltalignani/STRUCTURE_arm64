# Classes JAS précompilées (`jas.hist`, `jas.plot`, …) : provenance et licence

Issue : ltalignani/STRUCTURE_arm64 #13
Date des vérifications : 2026-11-26
Périmètre : les 593 `.class` du dossier `jas/` (aucune source, aucun JAR JAS dans l'archive officielle). Aucun binaire n'a été exécuté, sauf un test isolé de `Thread.stop()` sur le JDK 25 de test. Les archives ont été téléchargées dans un dossier de travail et seulement lues.

## 1. Réponse courte

- **Projet** : JAS (Java Analysis Studio), famille **JAS 2.x** (SLAC / FreeHEP, auteur principal Tony Johnson). Ce n'est ni JAS 1.x ni JAS 3 : le code de `jas.hist` correspond au plotter JAS(2) publié sous le nom `jas-plotter` (voir section 2). JAS 3 n'a pas pu être comparé (page JAS 3 en erreur 502).
- **Licence** : aucune licence n'est embarquée (ni dans les classes, ni dans l'archive officielle, ni dans le dépôt). La licence déclarée pour le plotter FreeHEP est **LGPL-2.1 ou ultérieure** (déclaration Debian, voir section 3). La page SLAC dit seulement « l'intention des auteurs est de distribuer JAS sous la LGPL ».
- **Sources** : le plotter `jas-plotter` 2.2.10 existe en source (tarball Debian). Il contient `jas/hist/JASHist.java` ; toutes les méthodes de `JASHist.class` y figurent. Ce n'est pas un build identique (voir section 2).
- **Dépôt public** : les classes `jas/` ne sont pas suivies par git (`*.class` est ignoré), mais **`class/Structure.jar` est suivi** depuis le commit initial et contient 528 classes `jas/` (build Java 1.4, différent du dossier `jas/`). Les classes sont donc déjà publiques sur GitHub, sans notice ni texte de licence.
- **JAR, `.app`, conda** : même constat. `Structure.app` lance `class/Structure.jar`. La recette bioconda s'appuie sur le tarball officiel, qui contient `jas/`. Redistribuer ces classes est possible sous LGPL-2.1+ seulement avec les obligations LGPL (texte de licence, notices, accès aux sources), et après traitement de deux fichiers jugés non compatibles (section 4).
- **JDK moderne** : aucune référence à `java.applet` dans les classes utilisées par le frontend. Pas d'API interne JDK (`jdeps -jdkinternals` vide). Deux points à corriger : `Thread.stop()` (lève `UnsupportedOperationException` sur JDK 25, testé) et `JApplet` (seulement dans une classe de test). Plusieurs dépendances manquent (section 5).

## 2. Provenance (preuves)

- Chaînes de version et d'URL dans les classes (`jas/util/pluginmanager/`) :
  - « requires JAS version … M or greater. Latest JAS version available at www-sldnt.slac.stanford.edu/jas. » (`InstallPluginsUI.class`, `UpdatePluginsUI.class`)
  - `http://jas.freehep.org/downloads.htm` et `http://jas.freehep.org/plugins/jasplugin.xml` (`AppVersionCheck.class`, `PluginManager.class`)
  - `Author: Tony Johnson` dans `jas/hist/test/TestJASHist.class`
- Dates : la page de téléchargement SLAC indique JAS 2.2.5 « Released April 2002 » et JAS 2.2.4 « June 2001 » ; les notes de version 2.2.5 recommandent JDK 1.4 et ne supportent plus JDK 1.1. Versions de format de classes : `jas/` local : 6 classes en version 45 (Java 1.1), 587 en version 46 (Java 1.2). Jar : 528 classes en version 48 (Java 1.4).
- Comparaison avec la source publique `jas-plotter` 2.2.10 (tarball Debian `jas-plotter_2.2.10+dfsg.orig.tar.gz`, sha256 `cbbc4608386af370f910f39be7bc9fb841a932f5412b3bab7260b743475a381b`) :
  - 256 classes de premier niveau `jas/` dans cette source ; 249 existent aussi dans le dossier `jas/` local.
  - Le dossier local contient en plus 151 classes absentes de cette source (principalement `jas.bean`, `jas.hep`, des `*NodeTraverser` de `jas.hist`). Elles viennent probablement d'un JAS 2.x complet, non publié dans `jas-plotter`.
  - 7 classes de la source ne sont pas dans le dossier local (ex. `jas/hist/JASHistUtil`, `jas/plot/ColorMap`).
  - `JASHist.class` : les 50 noms de méthodes/champs apparaissent dans `JASHist.java` de Debian (comparaison par noms, pas par bytecode).
  - Les 593 `.class` sont **identiques octet par octet** à ceux de l'archive officielle (`structure_frontend_src/jas/`, sha256 vérifié) : ce sont donc bien les classes que distribue le laboratoire Pritchard.

## 3. Licence (sources)

- **Page licence JAS 2.2.1 (SLAC)** : « It is the intention of the authors that JAS should be distributed under the GNU LGPL. » Ce n'est pas une licence accordée ; aucun titulaire de droits n'est nommé sur la page.
  - https://www-sldnt.slac.stanford.edu/jas/help/2.2.1/jashelp/license.htm
- **Page source (SLAC)** : CVS en lecture seule (`cvs.freehep.org`, module `jas`, accès anonyme), sans mention de licence ni de conditions de redistribution.
  - https://www-sldnt.slac.stanford.edu/jas/source.htm
- **Plotter FreeHEP `jas-plotter` (Debian copyright, sources.debian.org)** :
  - `Upstream-Name: JAS(2) Plotter`, `Upstream-Contact: The FreeHEP team`, `Source: http://java.freehep.org/jas-plotter`.
  - `Copyright: 2000-2007, CERN, Geneva` ; `2000-2007, SLAC, Stanford` ; `2000-2007, University of California Santa Cruz`.
  - `License: LGPL-2.1+`. Le même fichier indique : « No license files are included in upstream tarball » (le tarball amont n'a pas de fichier LICENSE). Les textes de référence renvoient vers `java.freehep.org/license.html` (non joignable au moment du test, HTTP 502).
  - `src/main/java/jas/util/encoder/GifEncoder.java` et `ImageEncoder.java` : copyright Jef Poskanzer 1996-1998, licence déclarée BSD-2-clause.
  - https://sources.debian.org/data/main/j/jas-plotter/2.2.10+dfsg-1/debian/copyright
- **Maven** : `org.freehep:jas-plotter` est indiqué sur MvnRepository comme LGPL 2.1 (résultat de recherche, page non lue : HTTP 403). Il est absent de l'index Maven Central de `org/freehep/` (pas d'entrée `jas*`) et le dépôt FreeHEP `java.freehep.org/maven2` renvoyait 502.
  - https://repo1.maven.org/maven2/org/freehep/ (liste, sans `jas-plotter`)
  - https://mvnrepository.com/artifact/org.freehep/jas-plotter (résultat de recherche seulement)
- **Wikipedia (source secondaire, à confirmer)** : JAS3 indiquée LGPL, dernière version 3.2.1 (2016). https://en.wikipedia.org/wiki/Java_Analysis_Studio

Conclusion licence : la source primaire la plus forte est la déclaration LGPL-2.1+ du plotter FreeHEP (via Debian). Pour les classes du dossier `jas/`, l'auteur n'a rien publié de vérifiable ; elles ne correspondent à aucune version publiée exactement.

## 4. Fichiers problématiques

Le packaging Debian `jas-plotter` 2.2.6 (`debian/README.source`) a retiré trois éléments pour raisons de licence :

- `src/main/java/tablelayout` (« not DFSG compliant ») : **absent** du dossier local, mais référencé par `jas/hist/JASHistPropStyle`, `JASHistPropAxis`, `JASHist2DPropStyle`.
- `jas/util/layout/PnutsLayout.java` (licence SPL, « not GPL compatible ») : **présent** localement (`jas/util/layout/PnutsLayout.class`).
- `jas/util/xml/XMLCharacterProperties.java` (Apache 1.1, « not GPL compatible ») : **présent** localement (`jas/util/xml/XMLCharacterProperties.class`).

Source : https://deb.debian.org/debian/pool/main/j/jas-plotter/jas-plotter_2.2.6+dfsg1-4.debian.tar.xz (`debian/README.source`).

## 5. Compatibilité JDK 25 (jdeps / jdeprscan)

Outils : OpenJDK 25.0.2 (Zulu) de `~/miniconda3/pkgs/openjdk-25.0.2-h258754b_0`.

- `jdeps --multi-release 25 -summary jas` : dépendances JDK `java.base`, `java.desktop`, `java.datatransfer`, `java.rmi`, `java.xml`. `java.rmi` existe toujours dans JDK 25 (`jas/util/rmi`).
- `jdeps -jdkinternals jas` : **aucun** accès à une API interne JDK.
- `java.applet` : **aucune** référence dans les classes. Seule `jas/hist/test/TestJASHist` étend `javax.swing.JApplet` (marqué `forRemoval=true` par jdeprscan) ; cette classe de test n'est pas utilisée par le frontend.
- `jdeprscan --release 25` (marqués `forRemoval=true`) :
  - `Thread.stop()` dans `jas/hist/Fitter`, `jas/util/pluginmanager/InstallPluginsUI`, `UpdatePluginsUI`. **Test sur JDK 25 : `stop()` lève `java.lang.UnsupportedOperationException`** (à corriger : annulation d'ajustement et mise à jour de plugins).
- Déprécié mais présent dans JDK 25 : `java.util.Observable/Observer` (plusieurs classes), `new Boolean(boolean)` (`OneDDataManager$HistMenuItem`).
- Dépendances absentes du dossier (jdeps « not found », 40 références) : `javax.help` (JavaHelp, non fourni par le JDK) dans `jas/util/HelpInterfaceImpl`, `org.apache.xerces` dans `XercesDOMParser`, `tablelayout`, `hep.analysis.*` (`jas/hep/*`), `jas.swingstudio.*`, `jas.job.HistogramAccess`, `org.freehep.graphics2d` (`ExportTest`). Plusieurs classes sont en plus incomplètes (classes internes manquantes, ex. `jas/hist/SliceOverlay`, `jas/hist/FitFailed`), donc le dossier est un sous-ensemble.
- **Chemin utilisé par STRUCTURE** : la fermeture transitive de `jas/hist/JASHist.class` et `jas/plot/PrintHelper.class` ne contient que des classes présentes dans le dossier et des modules JDK. Les références manquantes concernent `JASHistPropStyle`, `JASHistPropAxis`, `JASHist2DPropStyle` (boîtes de propriétés). Risque d'erreur `NoClassDefFoundError` à l'exécution si ces boîtes sont ouvertes : **non testé**.

## 6. Redistribution

| Canal | Constat | Remarque |
|---|---|---|
| Dépôt GitHub public | `class/Structure.jar` suivi depuis le commit `688d3bf` ; contient 528 classes `jas/` (build 1.4) et `jas/swingstudio/menus.xml`, `jasplugin.dtd`, GIFs | Déjà publié. Aucune notice LGPL dans le dépôt. Le `.gitignore` ne protège que le dossier `jas/`. |
| JAR | Idem : le jar est le vecteur de redistribution actuel | LGPL-2.1 permet la redistribution binaire avec obligations (texte de licence, notices, accès aux sources) |
| macOS `.app` | `Structure.app/Contents/MacOS/Structure` lance `class/Structure.jar` | Même constat que le JAR |
| Conda | La recette bioconda `structure` utilise le tarball officiel, qui contient `jas/` (593 fichiers identiques) | Redistribution conditionnée à la LGPL et aux mêmes obligations ; le tarball ne fournit ni licence ni source |

Obligations LGPL-2.1 à respecter si on garde les classes (à confirmer par un juriste) : fournir le texte de la licence, conserver les copyrights (CERN, SLAC, UC Santa Cruz 2000-2007), indiquer où obtenir la source correspondante (ex. `jas-plotter` 2.2.10 ou le tarball Debian), ne pas retirer les notices. Les deux fichiers PnutsLayout (SPL) et XMLCharacterProperties (Apache 1.1) doivent être examinés ou retirés avant toute publication.

## 7. Pistes d'action (décision à prendre)

1. Demander une licence écrite au laboratoire Pritchard ou aux auteurs JAS (contact indiqué sur la page SLAC `source.htm`).
2. Ajouter au dépôt un `NOTICE` et le texte LGPL-2.1, et documenter la source amont.
3. Retirer `class/Structure.jar` du suivi git, ou le régénérer sans les classes `jas/`, et documenter la dépendance avec les liens ci-dessus.
4. Séparément : 19 fichiers `.class` du frontend (`Plot/HistPlot.class` et autres) sont des stubs ECJ (`Unresolved compilation problems: JASHist cannot be resolved to a type`), donc à régénérer après build (ils sont ignorés par git).

## 8. Limites

- Aucune page FreeHEP (`jas.freehep.org`, `java.freehep.org`, `mvnrepository`) n'a pu être lue en direct : 502, 403 ou redirection vers une page en erreur. Les affirmations LGPL-2.1+ et les copyrights viennent de Debian (source secondaire, mais qui cite les en-têtes amont).
- Le lien `java.freehep.org/license.html` et la page JAS 3 (`jas.freehep.org/jas3`) n'ont pas été lus.
- Aucune comparaison binaire complète des classes amont et locales (les hashes diffèrent : versions de compilation distinctes).
- Hors périmètre : `com/sun/jimi` (présent dans l'archive officielle, avec `JimiLicenseInformation.class`) n'a pas été examiné.
- Ceci n'est pas un avis juridique.

## Sources

- SLAC, licence JAS 2.2.1 : https://www-sldnt.slac.stanford.edu/jas/help/2.2.1/jashelp/license.htm
- SLAC, page source JAS : https://www-sldnt.slac.stanford.edu/jas/source.htm
- SLAC, téléchargements JAS : https://www-sldnt.slac.stanford.edu/jas/downloads.htm
- SLAC, notes de version 2.2.5 : https://www-sldnt.slac.stanford.edu/jas/help/2.2.5/relnotes.htm
- SLAC, auteurs : https://www-sldnt.slac.stanford.edu/jas/authors.htm
- Debian, copyright jas-plotter 2.2.10 : https://sources.debian.org/data/main/j/jas-plotter/2.2.10+dfsg-1/debian/copyright
- Debian, tarball orig jas-plotter 2.2.10 : https://deb.debian.org/debian/pool/main/j/jas-plotter/jas-plotter_2.2.10+dfsg.orig.tar.gz
- Debian, packaging jas-plotter 2.2.6 (README.source) : https://deb.debian.org/debian/pool/main/j/jas-plotter/jas-plotter_2.2.6+dfsg1-4.debian.tar.xz
- Maven Central, index `org/freehep` : https://repo1.maven.org/maven2/org/freehep/
- MvnRepository, `org.freehep:jas-plotter` (résultat de recherche) : https://mvnrepository.com/artifact/org.freehep/jas-plotter
- Archive officielle frontend (Pritchard lab) : https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/structure_frontend_source.tar.gz
- Wikipedia, JAS (secondaire) : https://en.wikipedia.org/wiki/Java_Analysis_Studio
