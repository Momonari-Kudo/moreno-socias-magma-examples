FrobergSeries := function(n, d)
    assert n ge 1 and #d ge n;
    assert &and[a ge 1 : a in d];

    P<t> := PolynomialRing(Integers());
    raw := &*[ &+[t^j : j in [0..d[i]-1]] : i in [1..n] ];
    for i in [n+1..#d] do
        raw *:= 1-t^d[i];
    end for;

    H := P!0;
    e := 0;
    while Coefficient(raw, e) gt 0 do
        H +:= Coefficient(raw, e)*t^e;
        e +:= 1;
    end while;
    return H;
end function;

IsWRLFromGB := function(G)
    LG := [LeadingMonomial(g) : g in G | g ne 0];
    if #LG eq 0 then
        return true;
    end if;
    R := Parent(LG[1]);

    for e in {Degree(u) : u in LG} do
        lowest := Min([u : u in LG | Degree(u) eq e]);
        LGsmall := [u : u in LG | Degree(u) le e];
        for t in MonomialsOfDegree(R, e) do
            if t gt lowest then
                contained := false;
                for s in LGsmall do
                    divides, _ := IsDivisibleBy(t, s);
                    if divides then
                        contained := true;
                        break;
                    end if;
                end for;
                if not contained then
                    return false;
                end if;
            end if;
        end for;
    end for;
    return true;
end function;

CheckExample := function(F, d)
    assert #F gt 0 and #F eq #d;
    R := Universe(F);
    for j in [1..#F] do
        if F[j] ne 0 then
            assert IsHomogeneous(F[j])
                   and Degree(F[j]) eq d[j];
        end if;
    end for;

    expected := FrobergSeries(Rank(R), d);
    I := ideal<R | F>;
    G := [g : g in GroebnerBasis(I) | g ne 0];
    H := HilbertSeries(I);
    N := Numerator(H);
    hasH := N eq (Parent(N)!expected)*Denominator(H);
    return hasH, IsWRLFromGB(G), H, G;
end function;

// Search parameters.
p := 31; n := 8; MaxTrials := 100; seed := 20261031;

K := GF(p);
R<[x]> := PolynomialRing(K, n, "grevlex");
Mons := [t : t in MonomialsOfDegree(R, 2)];
Sort(~Mons);
Reverse(~Mons);

v1, v2, v3 := GetVersion();
printf "Magma V%o.%o-%o\n", v1, v2, v3;
printf "p=%o; n=%o; base seed=%o\n", p, n, seed;
printf "Monomial exponents: %o\n",
       [Exponents(t) : t in Mons];

for m in [n..2*n] do
    SetSeed(seed+m);
    d := [2 : j in [1..m]];
    found := false;

    for trial in [1..MaxTrials] do
        C := [[Random(0, p-1) : t in Mons] : j in [1..m]];
        F := [&+[(K!C[j][i])*Mons[i] : i in [1..#Mons]] : j in [1..m]];
        hasH, hasW, H, G := CheckExample(F, d);
        if hasH and hasW then
            printf "m=%o; trial=%o; seed=%o\n",
                   m, trial, seed+m;
            printf "C_%o := %o;\n", m, C;
            printf "Hilbert series: %o\n", H;
            printf "Leading monomials: %o\n",
                   [LeadingMonomial(g) : g in G];
            found := true;
            break;
        end if;
    end for;

    if not found then
        printf "m=%o: no example found in %o trials.\n",
               m, MaxTrials;
    end if;
end for;