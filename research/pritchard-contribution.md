# STRUCTURE (Pritchard lab) : voie de contribution et licence

Issue : ltalignani/STRUCTURE_arm64 #2
Date des vérifications : 2026-11-26
Sources : uniquement pages et archives officielles (Stanford / Pritchard lab). Aucun binaire n'a été exécuté ; les archives source ont été téléchargées dans un dossier de travail temporaire et seulement lues.

## 1. Dernière version

- Moteur (programme C console) : **STRUCTURE 2.3.4**, indiqué comme « current release » (`Jul 2012` sur la page de version, `January 2012` sur la page des known issues ; les dates sont incohérentes entre les deux pages). Chaîne de version dans le code : `2.3.4 (Jul 2012)`.
  - https://web.stanford.edu/group/pritchardlab/structure.html
  - https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/html/structure.html
  - https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/html/known_issues.html
- Frontend (GUI Java) : **inclus dans la version 2.3.4** (même numéro). Le bug multithread du frontend y est corrigé (« fixed in version 2.3.4 »).
  - known_issues.html (ci-dessus)
- Une page Stanford mentionne « Structure 2.3.X » sur la page software, sans précision de version.
  - https://web.stanford.edu/group/pritchardlab/software.html

## 2. Sources et binaires (URLs exactes, toutes en HTTP 200 au moment du contrôle)

Base : `https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/`

- Sources C du moteur : `.../structure_kernel_source.tar.gz` (66 735 octets, `structure_kernel_src/`, Makefile inclus).
- Sources Java du frontend : `.../structure_frontend_source.tar.gz` (2,6 Mo, `structure_frontend_src/`, dont `RunStructure.java`).
- Binaires avec frontend :
  - Linux : `.../release/structure_linux_frontend.tar.gz`
  - Windows : `.../release/Structure.msi`
  - macOS Intel : `.../release/Structure.dmg` (la page indique « Mac OS X (Intel processor) »)
- Binaires sans frontend (console) :
  - Linux : `.../release/structure_linux_console.tar.gz`
  - DOS/Windows : `.../release/structure_windows_console.zip`
  - macOS Intel : `.../release/structure_mac_console.tar.gz`
- Documentation : `.../structure_doc.pdf` (« Documentation for structure software: Version 2.3 », daté February 2, 2010).

Vérification locale du binaire macOS console : l'archive `structure_mac_console.tar.gz` contient `console/structure`, dont le format est `Mach-O 64-bit executable x86_64` (Intel uniquement).

**Aucun build arm64 / Apple Silicon** n'est proposé sur la page de téléchargement ni dans les archives. Le binaire macOS est uniquement x86_64.

Les archives `Last-Modified` indiquent 06 Nov 2013 pour les archives v2.3.4 (ce n'est pas la date de publication officielle).

## 3. Dépôt public, contribution, maintenance

- **Aucun dépôt GitHub officiel de STRUCTURE trouvé.** Le compte GitHub `PritchardLab` (type User) n'a que 2 dépôts publics, sans rapport avec STRUCTURE (`PSU-CIDD-COVID19`, `survivalofthelikeliest`). Les recherches `repos/structure` et `repos/pritchardlab/structure` renvoient 404. Pas de pull request acceptée à ma connaissance.
  - https://github.com/PritchardLab (vérifié via l'API)
- Canal de discussion officiel : forum Google Groups `structure-software`.
  - https://web.stanford.edu/group/pritchardlab/structure.html
  - https://web.stanford.edu/group/pritchardlab/contactInfo.html : « For structure-related questions please visit the Structure discussion forum. Jonathan is generally unable to respond to Structure-related emails sent directly to him unless they raise new scientific questions. » Contact direct : `pritch at stanford edu`.
- Signalement de bugs : lien « Bug Reports » qui pointe vers la page known_issues.html (pas un tracker). Un patch externe a été accepté par ce biais : « Linkage model crashes due to a memory misallocation. Thanks to bug report and patch from Alexis Simon (University of Montpellier), February 2019 ». Ce n'est pas une procédure de PR formelle.
  - https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/html/known_issues.html
- Maintenance : la dernière version publiée est 2.3.4 ; la dernière correction connue est un patch de février 2019 documenté sur la page known_issues. Pas de release plus récente trouvée. Le statut « maintenu » est donc **faible / peu actif** (rien de nouveau depuis 2013 sur les archives, un correctif documenté en 2019).

## 4. Licence

- **Aucun fichier LICENSE, COPYING ou README** dans les archives `structure_kernel_source.tar.gz`, `structure_frontend_source.tar.gz` et `structure_mac_console.tar.gz`. Aucun en-tête de licence dans `structure.c` (seulement « Code written by Daniel Falush, Melissa Hubisz, and Jonathan Pritchard ») ni dans `RunStructure.java`.
- Formulation officielle la plus proche : « The program structure is a free software package for using multi-locus genotype data to investigate population structure. » (page structure.html). Ce n'est pas un nom de licence ; aucune licence nommée (GPL, MIT, etc.) n'est donnée sur les pages officielles.
- Le document de référence (`structure_doc.pdf`) ne contient pas de section licence ; il donne seulement les consignes de citation (Pritchard et al. 2000 ; Falush et al. 2003, 2007 ; Hubisz et al. 2009).
- Composant tiers : `structure_frontend_src/library/neighbor/COPYRIGHT` est une notice PHYLIP (University of Washington, 1980-2008) qui autorise reproduction, modification et distribution sous conditions (notice conservée, pas d'intégration dans un produit générant des revenus, mention de la modification). Elle concerne ce code inclus, pas STRUCTURE lui-même.
- Bioconda (source secondaire, à traiter avec prudence) : la recette `structure` (meta.yaml, version 2.3.4) indique `license: MIT` et `home: https://web.stanford.edu/group/pritchardlab/structure.html`. Cette mention n'est confirmée par aucune source primaire.
  - https://raw.githubusercontent.com/bioconda/bioconda-recipes/master/recipes/structure/meta.yaml

Conséquence pratique : sans licence explicite de l'auteur, la modification et la redistribution (dont via bioconda) ne sont pas clairement autorisées par les sources primaires. La mention MIT de bioconda reste à confirmer auprès du lab (ou via le forum).

## 5. Frontend Java

- Oui, le lab distribue les sources Java du frontend : `structure_frontend_source.tar.gz` (lien « Java front end » sur la page v2.3.4). Contient `RunStructure.java`, `Controller/`, `Gui/`, `Obj/`, `Plot/`, etc. Pas de licence propre trouvée (cf. section 4).

## Lacunes (non vérifié à partir de sources primaires)

- Licence officielle : aucune trouvée. La mention « MIT » vient uniquement de bioconda.
- Date de publication exacte de 2.3.4 : contradictoire (Jul 2012 vs January 2012).
- Aucun binaire arm64 officiel ; le binaire Intel du frontend (Structure.dmg) n'a pas été analysé (seul le console macOS a été vérifié avec `file`).
- Aucun dépôt de développement public ; pas de politique écrite pour les PR.
- Les pages ont été lues une fois (non téléchargé les `.dmg` ni les `.msi`, seulement les en-têtes HTTP).
