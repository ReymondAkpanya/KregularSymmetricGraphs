# Explicit regular graphs with automorphism group of order at most 2.
#
# These are the examples listed in the appendix of the accompanying paper.
# Each graph is given by its proper, Aut-invariant d-edge-colouring: the
# colour classes M_1, ..., M_d are perfect matchings whose union is E(Gamma).
#
# Usage:   Read("small_automorphism_graphs/appendix_graphs.g");
#          VerifyAppendixExamples();

if LoadPackage("digraphs") = fail then
    Error("The GAP package 'digraphs' is required.");
fi;

APPENDIX_EXAMPLES := [
  rec(
    name := "Gamma1",
    description := "cubic prime graph with trivial automorphism group",
    degree := 3,
    vertices := 14,
    autOrder := 1,
    autGenerators := [  ],
    colourClasses := [
      [ [ 1, 3 ], [ 2, 9 ], [ 4, 5 ], [ 6, 10 ], [ 7, 14 ], [ 8, 11 ], [ 12, 13 ] ],
      [ [ 1, 10 ], [ 2, 13 ], [ 3, 11 ], [ 4, 8 ], [ 5, 9 ], [ 6, 7 ], [ 12, 14 ] ],
      [ [ 1, 12 ], [ 2, 3 ], [ 4, 6 ], [ 5, 7 ], [ 8, 9 ], [ 10, 11 ], [ 13, 14 ] ]
    ]
  ),
  rec(
    name := "Gamma2",
    description := "cubic prime graph with automorphism group of order 2",
    degree := 3,
    vertices := 16,
    autOrder := 2,
    autGenerators := [ (1,5)(2,6)(3,4)(7,10)(8,9)(11,15)(12,14)(13,16) ],
    colourClasses := [
      [ [ 1, 11 ], [ 2, 3 ], [ 4, 6 ], [ 5, 15 ], [ 7, 8 ], [ 9, 10 ], [ 12, 13 ], [ 14, 16 ] ],
      [ [ 1, 3 ], [ 2, 8 ], [ 4, 5 ], [ 6, 9 ], [ 7, 10 ], [ 11, 12 ], [ 13, 16 ], [ 14, 15 ] ],
      [ [ 1, 9 ], [ 2, 12 ], [ 3, 10 ], [ 4, 7 ], [ 5, 8 ], [ 6, 14 ], [ 11, 13 ], [ 15, 16 ] ]
    ]
  ),
  rec(
    name := "Gamma3",
    description := "4-regular prime graph with trivial automorphism group",
    degree := 4,
    vertices := 32,
    autOrder := 1,
    autGenerators := [  ],
    colourClasses := [
      [ [ 1, 2 ], [ 3, 14 ], [ 4, 16 ], [ 5, 6 ], [ 7, 11 ], [ 8, 12 ], [ 9, 13 ], [ 10, 15 ], [ 17, 18 ], [ 19, 20 ], [ 21, 22 ], [ 23, 24 ], [ 25, 26 ], [ 27, 28 ], [ 29, 30 ], [ 31, 32 ] ],
      [ [ 1, 3 ], [ 2, 4 ], [ 5, 9 ], [ 6, 10 ], [ 7, 8 ], [ 11, 12 ], [ 13, 14 ], [ 15, 16 ], [ 17, 32 ], [ 18, 19 ], [ 20, 21 ], [ 22, 23 ], [ 24, 25 ], [ 26, 27 ], [ 28, 29 ], [ 30, 31 ] ],
      [ [ 1, 12 ], [ 2, 15 ], [ 3, 4 ], [ 5, 7 ], [ 6, 8 ], [ 9, 10 ], [ 11, 14 ], [ 13, 16 ], [ 17, 25 ], [ 18, 26 ], [ 19, 27 ], [ 20, 28 ], [ 21, 29 ], [ 22, 30 ], [ 23, 31 ], [ 24, 32 ] ],
      [ [ 1, 17 ], [ 2, 18 ], [ 3, 19 ], [ 4, 20 ], [ 5, 21 ], [ 6, 22 ], [ 7, 23 ], [ 8, 24 ], [ 9, 25 ], [ 10, 26 ], [ 11, 27 ], [ 12, 28 ], [ 13, 29 ], [ 14, 30 ], [ 15, 31 ], [ 16, 32 ] ]
    ]
  ),
  rec(
    name := "Gamma4",
    description := "5-regular prime graph with trivial automorphism group",
    degree := 5,
    vertices := 64,
    autOrder := 1,
    autGenerators := [  ],
    colourClasses := [
      [ [ 1, 2 ], [ 3, 14 ], [ 4, 16 ], [ 5, 6 ], [ 7, 11 ], [ 8, 12 ], [ 9, 13 ], [ 10, 15 ], [ 17, 18 ], [ 19, 20 ], [ 21, 22 ], [ 23, 24 ], [ 25, 26 ], [ 27, 28 ], [ 29, 30 ], [ 31, 32 ], [ 33, 34 ], [ 35, 36 ], [ 37, 38 ], [ 39, 40 ], [ 41, 42 ], [ 43, 44 ], [ 45, 46 ], [ 47, 48 ], [ 49, 50 ], [ 51, 52 ], [ 53, 54 ], [ 55, 56 ], [ 57, 58 ], [ 59, 60 ], [ 61, 62 ], [ 63, 64 ] ],
      [ [ 1, 3 ], [ 2, 4 ], [ 5, 9 ], [ 6, 10 ], [ 7, 8 ], [ 11, 12 ], [ 13, 14 ], [ 15, 16 ], [ 17, 32 ], [ 18, 19 ], [ 20, 21 ], [ 22, 23 ], [ 24, 25 ], [ 26, 27 ], [ 28, 29 ], [ 30, 31 ], [ 33, 64 ], [ 34, 35 ], [ 36, 37 ], [ 38, 39 ], [ 40, 41 ], [ 42, 43 ], [ 44, 45 ], [ 46, 47 ], [ 48, 49 ], [ 50, 51 ], [ 52, 53 ], [ 54, 55 ], [ 56, 57 ], [ 58, 59 ], [ 60, 61 ], [ 62, 63 ] ],
      [ [ 1, 12 ], [ 2, 15 ], [ 3, 4 ], [ 5, 7 ], [ 6, 8 ], [ 9, 10 ], [ 11, 14 ], [ 13, 16 ], [ 17, 25 ], [ 18, 26 ], [ 19, 27 ], [ 20, 28 ], [ 21, 29 ], [ 22, 30 ], [ 23, 31 ], [ 24, 32 ], [ 33, 37 ], [ 34, 38 ], [ 35, 39 ], [ 36, 40 ], [ 41, 45 ], [ 42, 46 ], [ 43, 47 ], [ 44, 48 ], [ 49, 53 ], [ 50, 54 ], [ 51, 55 ], [ 52, 56 ], [ 57, 61 ], [ 58, 62 ], [ 59, 63 ], [ 60, 64 ] ],
      [ [ 1, 17 ], [ 2, 18 ], [ 3, 19 ], [ 4, 20 ], [ 5, 21 ], [ 6, 22 ], [ 7, 23 ], [ 8, 24 ], [ 9, 25 ], [ 10, 26 ], [ 11, 27 ], [ 12, 28 ], [ 13, 29 ], [ 14, 30 ], [ 15, 31 ], [ 16, 32 ], [ 33, 61 ], [ 34, 62 ], [ 35, 63 ], [ 36, 64 ], [ 37, 41 ], [ 38, 42 ], [ 39, 43 ], [ 40, 44 ], [ 45, 49 ], [ 46, 50 ], [ 47, 51 ], [ 48, 52 ], [ 53, 57 ], [ 54, 58 ], [ 55, 59 ], [ 56, 60 ] ],
      [ [ 1, 33 ], [ 2, 34 ], [ 3, 35 ], [ 4, 36 ], [ 5, 37 ], [ 6, 38 ], [ 7, 39 ], [ 8, 40 ], [ 9, 41 ], [ 10, 42 ], [ 11, 43 ], [ 12, 44 ], [ 13, 45 ], [ 14, 46 ], [ 15, 47 ], [ 16, 48 ], [ 17, 49 ], [ 18, 50 ], [ 19, 51 ], [ 20, 52 ], [ 21, 53 ], [ 22, 54 ], [ 23, 55 ], [ 24, 56 ], [ 25, 57 ], [ 26, 58 ], [ 27, 59 ], [ 28, 60 ], [ 29, 61 ], [ 30, 62 ], [ 31, 63 ], [ 32, 64 ] ]
    ]
  )
];

# Build the Digraph (with symmetric arcs) of an example record.
AppendixExampleDigraph := function(r)
    local edges;
    edges := Concatenation(r.colourClasses);
    return DigraphSymmetricClosure(DigraphByEdges(edges, r.vertices));
end;

# Check degree, that each colour class is a perfect matching, that the
# colouring is proper, and that the automorphism group is as claimed.
VerifyAppendixExamples := function()
    local r, gamma, A, M, covered, allEdges, ok, total;
    total := true;
    for r in APPENDIX_EXAMPLES do
        ok := true;
        gamma := AppendixExampleDigraph(r);
        ok := ok and Set(OutDegrees(gamma)) = [ r.degree ];
        allEdges := [];
        for M in r.colourClasses do
            covered := Concatenation(M);
            ok := ok and Set(covered) = [1 .. r.vertices]
                     and Length(covered) = r.vertices;
            Append(allEdges, List(M, Set));
        od;
        ok := ok and Length(Set(allEdges)) = Length(allEdges);
        A := AutomorphismGroup(gamma);
        ok := ok and Size(A) = r.autOrder;
        if r.autOrder > 1 then
            ok := ok and A = Group(r.autGenerators);
        fi;
        Print(r.name, ": degree ", r.degree, ", ", r.vertices,
              " vertices, |Aut| = ", Size(A), " -> ");
        if ok then Print("ok\n"); else Print("FAILED\n"); fi;
        total := total and ok;
    od;
    return total;
end;

# The four graphs as named globals, ready to use after reading this file.
# Each is a Digraph with symmetric arcs; the colour classes of the
# Aut-invariant edge-colouring are APPENDIX_EXAMPLES[i].colourClasses.
Gamma1 := AppendixExampleDigraph(APPENDIX_EXAMPLES[1]);
Gamma2 := AppendixExampleDigraph(APPENDIX_EXAMPLES[2]);
Gamma3 := AppendixExampleDigraph(APPENDIX_EXAMPLES[3]);
Gamma4 := AppendixExampleDigraph(APPENDIX_EXAMPLES[4]);
