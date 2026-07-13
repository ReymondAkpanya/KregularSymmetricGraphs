# K-Regular Graphs with Prescribed Automorphism Groups

This repository accompanies the paper on regular graphs with prescribed automorphism groups and strong embeddings.  The code implements the constructive part of the paper: for a finite group `G` and an integer `k >= 3`, it builds a `k`-regular graph whose automorphism group is isomorphic to `G`.

The construction follows the paper's split into the cubic, 4-regular, and 5-regular base cases, and then uses Cartesian products with cubic prime graphs with trivial automorphism group for higher degrees.

## Contents

- `magma/k_regular_graphs.m`  
  Magma implementation.  The main function is
  `KRegularGraphWithGivenAutomorphismGroup(G, gens, k)`.

- `gap/k_regular_graphs.g`  
  GAP implementation using the `digraphs` package.  The same main function returns a Digraph with symmetric arcs.

- `gap/test_smallgroups.g`  
  GAP test script using the SmallGroups library.  It checks examples for `3 <= k <= 10`, subject to a configurable vertex bound.

## GAP Usage

From the repository root:

```gap
Read("gap/k_regular_graphs.g");

G := SymmetricGroup(3);
gens := SmallGeneratingSet(G);
gamma := KRegularGraphWithGivenAutomorphismGroup(G, gens, 4);

AutomorphismGroup(gamma);
```

Run the tests with:

```bash
gap -q gap/test_smallgroups.g
```

The test limits can be changed at the top of `gap/test_smallgroups.g`.

## Magma Usage

```magma
load "magma/k_regular_graphs.m";

G := SymmetricGroup(3);
gens := [G.1, G.2];
gamma := KRegularGraphWithGivenAutomorphismGroup(G, gens, 4);

AutomorphismGroup(gamma);
```

