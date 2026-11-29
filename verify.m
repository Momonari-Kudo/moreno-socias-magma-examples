// Recheck all nine recorded inputs. No search and no random choices.
load "check.m";
load "setup.m";

v1, v2, v3 := GetVersion();
printf "Magma V%o.%o-%o\n", v1, v2, v3;
printf "GF(%o), %o variables, grevlex. Verifying stored examples.\n", p, n;

for m in [8..16] do
    F := ReconstructExample(m);
    hasH, hasW, H, G := CheckExample(F, [2 : j in [1..m]]);
    printf "\n------------------------------------------------------------\n";
    printf "m = %o\n", m;
    printf "Hilbert series: %o\n", H;
    printf "Number of reduced Groebner basis elements: %o\n", #G;
    printf "Predicted Hilbert series: %o; WRL initial ideal: %o\n", hasH, hasW;
    assert hasH and hasW;
end for;

printf "\nPASS: all nine examples satisfy both conditions.\n";
