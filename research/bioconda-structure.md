# Recette bioconda `structure` et osx-arm64

Ticket : [ltalignani/STRUCTURE_arm64#3](https://github.com/ltalignani/STRUCTURE_arm64/issues/3)
Date des constats : 2026-11-26. Toutes les affirmations sont sourcées ; les points non vérifiés sont marqués **[non vérifié]**.

## Synthèse

- La recette `structure` existe dans bioconda-recipes, version **2.3.4**, build number **7**.
- Elle n'est construite que pour **linux-64** et **osx-64**. Aucun build **osx-arm64** n'existe sur Anaconda.org.
- Le `meta.yaml` ne contient pas de clé `extra: additional-platforms`, donc la CI bioconda ne construit pas osx-arm64 pour cette recette.
- Aucune PR ni issue bioconda-recipes spécifique à `structure` (échec, osx-arm64) n'a été trouvée.
- Procédure bioconda : ajouter `extra: additional-platforms: [osx-arm64]` au `meta.yaml`, ouvrir une PR, obtenir la relecture (label « please review & merge »), la CI macOS ARM tourne sur CircleCI.
- Bioconda demande que le support d'une plateforme non prévue par l'auteur soit d'abord traité en amont (auteurs du logiciel), pas uniquement dans le dépôt bioconda.
- Le tarball amont est accessible et son md5 correspond à celui de la recette. Le Makefile amont ne contient pas de flags spécifiques à l'architecture. Une compilation locale arm64 n'a pas pu être faite (voir section « Limites »).

## 1. La recette existe

- Répertoire `recipes/structure/` avec `build.sh` et `meta.yaml` ([arbre GitHub](https://github.com/bioconda/bioconda-recipes/tree/master/recipes/structure), listé via l'API `repos/bioconda/bioconda-recipes/contents/recipes/structure`).
- Dernier commit touchant le chemin : `c7b640b9f`, « Bulk (#53091) », 2025-01-08 ([historique](https://github.com/bioconda/bioconda-recipes/commits/master/recipes/structure)). Historique : création en 2017 (`6c0c352d9`, « new structure (#6105) »).
- Version : 2.3.4 ; build 7 ([meta.yaml](https://github.com/bioconda/bioconda-recipes/blob/master/recipes/structure/meta.yaml)).

### meta.yaml (verbatim, [source](https://github.com/bioconda/bioconda-recipes/blob/master/recipes/structure/meta.yaml))

```yaml
{% set version = "2.3.4" %}

package:
  name: structure
  version: {{ version }}

source:
  url: https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/structure_kernel_source.tar.gz
  md5: 4e0591678cdbfe79347d272b5dceeda1

build:
  number: 7

requirements:
  build:
    - make
    - {{ compiler('c') }}
  host:
  run:

test:
  commands:
    - structure | grep -F 'Version {{ version }}'

about:
  home: 'https://web.stanford.edu/group/pritchardlab/structure.html'
  license: MIT
  summary: "The program structure is a free software package for using multi-locus genotype data to investigate population structure. ..."

extra:
  identifiers:
    - biotools:Structure
```

(Le champ `summary` est tronqué ici ; texte complet dans la source.)

### build.sh (verbatim, [source](https://github.com/bioconda/bioconda-recipes/blob/master/recipes/structure/build.sh))

```bash
#!/bin/bash

make CC="${CC} -fcommon ${CFLAGS} ${CPPFLAGS} ${LDFLAGS}"

install -d "${PREFIX}/bin"
install structure "${PREFIX}/bin/"
```

Points notables :
- Pas de patch dans le répertoire de la recette (seuls `build.sh` et `meta.yaml` existent).
- Compilateur : `{{ compiler('c') }}` ; le `build.sh` ajoute `-fcommon` (nécessaire pour un code C ancien à variables globales « common »).
- Pas de `run_exports`, pas de `host:`, pas de dépendance d'exécution.
- Test : `structure | grep -F 'Version 2.3.4'`.
- Source : tarball Stanford, md5 `4e0591678cdbfe79347d272b5dceeda1`. Vérifié le 2026-11-26 : HTTP 200 et md5 identique. Le tarball contient `structure_kernel_src/Makefile` avec `CC = gcc`, `OPT = -O3`, `CFLAGS = -Wall -pedantic` ; les lignes `-m64 -static` sont commentées. Aucun fichier d'assembleur ou flag x86 trouvé dans le Makefile (grep `static|-m64|asm|x86|sse`).

## 2. Plateformes construites

- Anaconda.org, API `https://api.anaconda.org/package/bioconda/structure` : `latest_version` = 2.3.4 ; sous-répertoires présents : **linux-64, osx-64** uniquement ; 18 fichiers au total ; 9 fichiers osx-64 (dernier : `structure-2.3.4-h18d8cf3_7.tar.bz2`, 2024-12-10).
- `conda search -c bioconda structure --platform osx-arm64` : aucun résultat exact (seules des correspondances floues d'autres paquets). `--platform osx-64` : builds 2.3.4 présents.
- Présence de `extra: additional-platforms` : absent du `meta.yaml` ci-dessus.
- Procédure de CI : `scripts/check-for-additional-platforms.sh` lit `extra.additional-platforms` ; le job osx-arm64 CircleCI n'effectue le build que si une recette du commit le déclare ([script](https://github.com/bioconda/bioconda-recipes/blob/master/scripts/check-for-additional-platforms.sh), [config CircleCI](https://github.com/bioconda/bioconda-recipes/blob/master/.circleci/config.yml)).

## 3. Échecs, issues et PR connus

- Recherche `structure` dans les titres de PR bioconda-recipes (ouvertes et fermées) : aucune PR concernant la recette `structure` elle-même. Les résultats sont des `biobb_structure_*`, `structure-threader`, ou des homonymes.
- Recherche `structure osx`, `structure arm64`, `bioconda structure` : aucune issue bioconda-recipes pertinente.
- Recherche `osx-arm64` dans les PR bioconda-recipes : PR ouvertes pertinentes pour le contexte, sans rapport direct avec `structure` : [#60443 « add osx-arm64 »](https://github.com/bioconda/bioconda-recipes/pull/60443) (ouverte), [#61329 « Update meta.yaml to support OSX ARM64 »](https://github.com/bioconda/bioconda-recipes/pull/61329) (ouverte), [#72028 « Rebuild astraq 0.5.8 (build 1) for osx-arm64 »](https://github.com/bioconda/bioconda-recipes/pull/72028) (mergée, exemple de rebuild ciblé).
- Issue sur la suppression d'un bloc additional-platforms : [#68790](https://github.com/bioconda/bioconda-recipes/issues/68790) (metamdbg, 1.3) : exemple d'une recette ayant perdu osx-arm64.
- Ce dépôt : issues #1 (portage), #2 (licence), #9 (plan osx-arm64) ; issue #3 (ce ticket).

## 4. Procédure bioconda actuelle pour ajouter osx-arm64

Source principale : [Developer docs, « aarch64 and arm64 builds »](https://bioconda.github.io/developer/aarch64.html) (dernière mise à jour indiquée sur la page : 2026-08-02).

- Opt-in : ajouter dans `meta.yaml`
  ```yaml
  extra:
    additional-platforms:
      - osx-arm64
  ```
  (exemple cité par la doc : `linux-aarch64` et `osx-arm64` ensemble).
- Les jobs macOS ARM de PR et master restent sur CircleCI (runners rares) ; les builds bulk et nightly macOS ARM tournent sur GitHub Actions. Le job CircleCI macOS ARM s'arrête avant l'installation de l'environnement si aucune recette du commit ne déclare osx-arm64 ([doc](https://bioconda.github.io/developer/aarch64.html), [master.yml commentaire](https://github.com/bioconda/bioconda-recipes/blob/master/.github/workflows/master.yml)).
- Dépôt de l'entrée : PR suivant le template ([PULL_REQUEST_TEMPLATE.md](https://github.com/bioconda/bioconda-recipes/blob/master/.github/PULL_REQUEST_TEMPLATE.md)) : « Add » ou « Update » en premier mot du titre ; les PR nécessitent une relecture avant fusion ; le label « please review & merge » est posé par un membre bioconda, sinon via le commentaire `@BiocondaBot please add label`.
- Procédure générale : [Contributor workflow](https://bioconda.github.io/contributor/workflow.html) ; [Guidelines](https://bioconda.github.io/contributor/guidelines.html).
- Numéro de build : le guide indique que « the build number ... can be used to trigger a new build for a package whose version has not changed » ; la première recette d'une version doit avoir build 0. Pour un ajout de plateforme sur une version existante, le numéro de build doit donc être incrémenté (7 -> 8) pour que le nouveau `meta.yaml` produise un paquet distinct : [Guidelines, « Build numbers »](https://bioconda.github.io/contributor/guidelines.html). **[non vérifié]** : que la CI bioconda exige explicitement l'incrément pour un simple ajout de plateforme ; la doc ne le dit pas en ces termes.
- Compilateurs : `{{ compiler('c') }}` est la macro requise ; la doc précise que les compilateurs sont gérés par cette macro ([Guidelines](https://bioconda.github.io/contributor/guidelines.html)). Aucune contrainte spécifique à osx-arm64 n'est documentée dans la page `aarch64`. La contrainte projet (compiler uniquement avec clang, cible arm64-apple-macos13) relève du dépôt de ce ticket, pas de bioconda.
- Support de plateforme non prévue par l'auteur : la doc demande de traiter d'abord le sujet avec les auteurs amont, « Bioconda is just a distribution mechanism ... not appropriate for software development work on a package (like supporting an additional platform) to be exclusively performed in the Bioconda repo » ([Guidelines, « Support for other platforms »](https://bioconda.github.io/contributor/guidelines.html)). Ici, l'auteur (Pritchard lab) n'a pas publié de support arm64 à notre connaissance **[non vérifié]**.

## 5. Limites de cette recherche

- Aucune compilation arm64 locale n'a été réalisée : une tentative de compilation du tarball amont dans le scratchpad a été refusée par le classifieur de permissions. Le résultat « le code compile tel quel sur arm64 avec clang » reste donc **non vérifié**.
- Le CI bioconda n'a pas été exécuté ; la liste des PR ouvertes est une recherche par titre et mots-clés, pas une liste exhaustive de l'historique des commentaires.
- Licence : la recette déclare `MIT` ; la question de licence amont est traitée dans l'issue #2 et n'a pas été vérifiée ici.

## Sources

- Recette : https://github.com/bioconda/bioconda-recipes/tree/master/recipes/structure
- meta.yaml : https://github.com/bioconda/bioconda-recipes/blob/master/recipes/structure/meta.yaml
- build.sh : https://github.com/bioconda/bioconda-recipes/blob/master/recipes/structure/build.sh
- Historique : https://github.com/bioconda/bioconda-recipes/commits/master/recipes/structure
- Anaconda.org API : https://api.anaconda.org/package/bioconda/structure
- Doc aarch64 : https://bioconda.github.io/developer/aarch64.html
- Guidelines : https://bioconda.github.io/contributor/guidelines.html
- Workflow : https://bioconda.github.io/contributor/workflow.html
- Template PR : https://github.com/bioconda/bioconda-recipes/blob/master/.github/PULL_REQUEST_TEMPLATE.md
- Script additional-platforms : https://github.com/bioconda/bioconda-recipes/blob/master/scripts/check-for-additional-platforms.sh
- Upstream : https://web.stanford.edu/group/pritchardlab/structure_software/release_versions/v2.3.4/structure_kernel_source.tar.gz
