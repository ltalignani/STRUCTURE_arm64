set -e
cd /w
r(){ ./bin/structure_linux_i386 -m mainparams -e "$1" -i testdata1 -o "$2" -K "$3" -N 200 -L 5 -D "$4" > "$2.log" 2>&1; }
r extraparams o_K2_s2245 2 2245
r extraparams o_K3_s7 3 7
r extra_noadm o_noadm_s11 2 11
r extra_pop o_pop_s13 2 13
r extra_loc o_loc_s17 2 17
for s in 1 2 3 4 5 6 7 8 9 10; do r extraparams rep_K2_s$s 2 $s; done
