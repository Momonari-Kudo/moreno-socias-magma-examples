# Quadratic examples for Moreno–Socías' conjecture

Computational data for *Specialization of Gröbner Bases and a Criterion for Moreno-Socías' Conjecture* by Momonari Kudo and Kazuhiro Yokoyama.

For each `m = 8,...,16`, the recorded input consists of `m` quadrics in eight variables over GF(31). It satisfies two conditions: its quotient has the Hilbert series predicted by Fröberg's conjecture and its initial ideal is weakly reverse lexicographic (WRL) for graded reverse lexicographic order with `x1 > ... > x8`. The computations below are in characteristic 31; see the paper for the deduction in characteristic zero.

**To read the equations**, click a value of `m` in the first column. No software is needed. **To verify the examples**, run `magma verify.m` from this directory. No random search is needed.

| Equations | Successful search trial | Hilbert function, starting in degree 0 | Reduced basis size |
|---:|---:|:---|---:|
| [m = 8](equations/m08.txt) | 1 | 1, 8, 28, 56, 70, 56, 28, 8, 1 | 128 |
| [m = 9](equations/m09.txt) | 2 | 1, 8, 27, 48, 42 | 97 |
| [m = 10](equations/m10.txt) | 1 | 1, 8, 26, 40, 15 | 84 |
| [m = 11](equations/m11.txt) | 1 | 1, 8, 25, 32 | 74 |
| [m = 12](equations/m12.txt) | 1 | 1, 8, 24, 24 | 64 |
| [m = 13](equations/m13.txt) | 1 | 1, 8, 23, 16 | 61 |
| [m = 14](equations/m14.txt) | 1 | 1, 8, 22, 8 | 58 |
| [m = 15](equations/m15.txt) | 1 | 1, 8, 21 | 55 |
| [m = 16](equations/m16.txt) | 1 | 1, 8, 20 | 53 |

The Hilbert function is zero after the last displayed degree. Each row refers to a separately recorded sequence: the different values of `m` do not denote prefixes of a common list.

## Verify the stored examples

Start Magma in the directory containing this README, then enter:

```magma
load "verify.m";
```

Alternatively, from a shell in the same directory, run:

```sh
magma verify.m
```

[verify.m](verify.m) reconstructs each input, recomputes the Hilbert series and reduced Gröbner basis, checks the predicted series and WRL condition, and reports the results for each `m`. Successful completion ends with `PASS: all nine examples satisfy both conditions.` The computation uses [check.m](check.m) and [setup.m](setup.m).

## Coefficients and expanded polynomials

[examples.m](examples.m) contains the nine original integer matrices `C_8`, ..., `C_16` and the ordered list `MonomialExponents` of 36 quadratic monomials. In row `j` of `C_m`, entry `i` is the coefficient of the monomial with exponent vector `MonomialExponents[i]` in the polynomial `f_j`. Entries are represented by integers from 0 to 30. These matrices and the exponent list specify the inputs independently of the Magma version or random-number generator.

The plain-text [equations](equations/) are expanded from those matrices. They use `x1,...,x8` for Magma's `x[1],...,x[8]`. To display the polynomials directly in Magma without computing a Gröbner basis:

```magma
DisplayCases := [8];        // choose [12], for example, or [8..16] for all nine
load "show.m";
```

## Original search

[search.m](search.m) is the original standalone search script. The [recorded search output](output/search.txt) contains the ordered exponent vectors, successful trial numbers, seeds, matrices, Hilbert series, and leading monomials. It was produced with **Magma V2.25-3**. The base seed was `20261031`; each case used `SetSeed(20261031 + m)` and at most 100 trials. To repeat the search, run `magma search.m` or enter `load "search.m";` in Magma. To check the published inputs, use `verify.m` instead.

For readability, the published transcript uses a heading for each case, omits the original machine's local loading path and uses consistent line endings. The mathematical output is unchanged.
