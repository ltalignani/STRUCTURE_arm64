# Oracle de référence — STRUCTURE 2.3.4, testdata1

Données et paramètres : `params/` (testdata1 et fichiers de paramètres de `structure_*_console.tar.gz` v2.3.4 ;
`MARKERNAMES=0`, `POPFLAG=1`, `RANDOMIZE=0`). Ligne de commande commune :
`structure -m mainparams -e <extra> -i testdata1 -o <out> -K <K> -N 200 -L 5 -D <seed>`

Runs : `o_K2_s2245`, `o_K3_s7`, `o_noadm_s11` (NOADMIX=1), `o_pop_s13` (USEPOPINFO=1), `o_loc_s17` (LOCPRIOR=1), `rep_K2_s1..10`.

| Dossier | Binaire |
|---|---|
| `macos_x86_64/` | binaire officiel `structure_mac_console.tar.gz` (x86_64) sous Rosetta 2, macOS 27.0.1 |
| `linux_i386/` | binaire officiel `structure_linux_console.tar.gz` (ELF i386) dans `debian:stable-slim` linux/amd64 (Docker, `run_linux_docker.sh`) |
| `arm64/` | sources officielles `structure_kernel_source.tar.gz` non modifiées, `clang -target arm64-apple-macos13 -O3 -Wall -pedantic` (Apple clang 21.0.0) |

Résultats :
- arm64 vs macOS x86_64 : **15/15 fichiers identiques** (hors ligne « Command line arguments »).
- arm64 vs Linux i386 : chaînes différentes (le `rand()` de la glibc n'est pas celui de macOS) ; **équivalence statistique** sur 10 répétitions K=2 : LnP(D) −3968.16 ± 0.80 (arm64) vs −3968.12 ± 0.83 (Linux) ; proportions d'appartenance max par population identiques à ±0.002.

Les binaires officiels ne sont pas redistribués ici (licence non explicite).
