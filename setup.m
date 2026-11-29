// Shared by verify.m and show.m; run from the repository root.
load "examples.m";

p := 31;
n := 8;
K := GF(p);
R<[x]> := PolynomialRing(K, n, "grevlex");

// Reconstruct the columns in the archived order, rather than relying on
// the order in which MonomialsOfDegree happens to enumerate monomials.
assert #MonomialExponents eq 36;
for e in MonomialExponents do
    assert #e eq n and &+e eq 2 and &and[a ge 0 : a in e];
end for;
Mons := [&*[(R.i)^e[i] : i in [1..n]] : e in MonomialExponents];
assert [Exponents(t) : t in Mons] eq MonomialExponents;
sortedMons := [t : t in MonomialsOfDegree(R, 2)];
Sort(~sortedMons);
Reverse(~sortedMons);
assert Mons eq sortedMons;
assert #CoefficientMatrices eq 9;

ReconstructExample := function(m)
    assert m ge 8 and m le 16;
    C := CoefficientMatrices[m-7];
    assert #C eq m;
    for row in C do
        assert #row eq #Mons;
        assert &and[a ge 0 and a lt p : a in row];
    end for;
    return [&+[(K!row[i])*Mons[i] : i in [1..#Mons]] : row in C];
end function;
