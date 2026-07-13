# GAP/Digraphs implementation of the regular graph constructions.
# The public constructor returns a Digraph with symmetric arcs.

if LoadPackage("digraphs") = fail then
    Error("The GAP package 'digraphs' is required.");
fi;

KRegMod1 := function(i, n)
    return ((i - 1) mod n) + 1;
end;

KRegEdge := function(u, v)
    if u < v then
        return [u, v];
    fi;
    return [v, u];
end;

KRegAddEdge := function(edges, u, v)
    if u <> v then
        Add(edges, [u, v]);
    fi;
end;

KRegAddColouredEdge := function(edges, colours, u, v, c)
    if u <> v then
        Add(edges, [u, v]);
        Add(colours, [u, v, c]);
    fi;
end;

KRegMissingColour3 := function(a, b)
    return Difference([1, 2, 3], [a, b])[1];
end;

KRegMissingColour4Cycle := function(a, b)
    local pair;
    pair := Set([a, b]);
    if pair = [2, 3] then
        return 1;
    elif pair = [3, 4] then
        return 2;
    elif pair = [1, 4] then
        return 3;
    elif pair = [1, 2] then
        return 4;
    fi;
    Error("The pair does not occur in the local 4-cycle.");
end;

KRegStarColour5 := function(j)
    if j = 1 then
        return 2;
    elif j = 2 then
        return 3;
    elif j = 3 then
        return 4;
    elif j = 4 then
        return 1;
    fi;
    Error("Star colour is only defined for j=1..4.");
end;

KRegGraphFromEdges := function(vertices, edges)
    local indexed, e, u, v;
    indexed := [];
    for e in edges do
        u := Position(vertices, e[1]);
        v := Position(vertices, e[2]);
        if u = fail or v = fail then
            Error("Edge endpoint is not in the vertex list.");
        fi;
        if u <> v then
            Add(indexed, KRegEdge(u, v));
        fi;
    od;
    return rec(vertices := ShallowCopy(vertices), edges := Set(indexed));
end;

KRegGraphFromIndexedEdges := function(n, edges)
    local e;
    return rec(vertices := [1 .. n], edges := Set(List(edges, e -> KRegEdge(e[1], e[2]))));
end;

KRegSymmetricEdgeSet := function(gamma)
    local arcs, e;
    arcs := [];
    for e in gamma.edges do
        Add(arcs, [e[1], e[2]]);
        Add(arcs, [e[2], e[1]]);
    od;
    return Set(arcs);
end;

KRegToDigraph := function(gamma)
    return DigraphByEdges(KRegSymmetricEdgeSet(gamma));
end;

CubicTrivialGraph := function()
    return KRegGraphFromIndexedEdges(14, [
        [1,3], [1,10], [1,12], [2,3], [2,9], [2,13], [3,11],
        [4,5], [4,6], [4,8], [5,7], [5,9], [6,7], [6,10],
        [7,14], [8,9], [8,11], [10,11], [12,13], [12,14],
        [13,14]
    ]);
end;

CubicOrderTwoGraph := function()
    return KRegGraphFromIndexedEdges(16, [
        [1,3], [1,9], [1,11], [2,3], [2,8], [2,12], [3,10],
        [4,5], [4,6], [4,7], [5,8], [5,15], [6,9], [6,14],
        [7,8], [7,10], [9,10], [11,12], [11,13], [12,13],
        [13,16], [14,15], [14,16], [15,16]
    ]);
end;

FourTrivialGraph := function()
    return KRegGraphFromIndexedEdges(32, [
        [1,2], [1,3], [1,12], [1,17], [2,4], [2,15], [2,18],
        [3,4], [3,14], [3,19], [4,16], [4,20], [5,6], [5,7],
        [5,9], [5,21], [6,8], [6,10], [6,22], [7,8], [7,11],
        [7,23], [8,12], [8,24], [9,10], [9,13], [9,25],
        [10,15], [10,26], [11,12], [11,14], [11,27], [12,28],
        [13,14], [13,16], [13,29], [14,30], [15,16], [15,31],
        [16,32], [17,18], [17,25], [17,32], [18,19], [18,26],
        [19,20], [19,27], [20,21], [20,28], [21,22], [21,29],
        [22,23], [22,30], [23,24], [23,31], [24,25], [24,32],
        [25,26], [26,27], [27,28], [28,29], [29,30], [30,31],
        [31,32]
    ]);
end;

FourOrderTwoGraph := function()
    return KRegGraphFromIndexedEdges(28, [
        [1,3], [1,10], [1,12], [1,15], [2,3], [2,9], [2,13],
        [2,16], [3,11], [3,17], [4,5], [4,6], [4,8], [4,18],
        [5,7], [5,9], [5,19], [6,7], [6,10], [6,20], [7,14],
        [7,21], [8,9], [8,11], [8,22], [9,23], [10,11],
        [10,24], [11,25], [12,13], [12,14], [12,26], [13,14],
        [13,27], [14,28], [15,17], [15,24], [15,26], [16,17],
        [16,23], [16,27], [17,25], [18,19], [18,20], [18,22],
        [19,21], [19,23], [20,21], [20,24], [21,28], [22,23],
        [22,25], [24,25], [26,27], [26,28], [27,28]
    ]);
end;

FiveTrivialGraph := function()
    local base, edges, i;
    base := FourTrivialGraph();
    edges := ShallowCopy(base.edges);
    for i in [1 .. 32] do
        KRegAddEdge(edges, i, i + 32);
    od;
    Append(edges, [
        [33,34], [33,37], [33,61], [33,64], [34,35], [34,38],
        [34,62], [35,36], [35,39], [35,63], [36,37], [36,40],
        [36,64], [37,38], [37,41], [38,39], [38,42], [39,40],
        [39,43], [40,41], [40,44], [41,42], [41,45], [42,43],
        [42,46], [43,44], [43,47], [44,45], [44,48], [45,46],
        [45,49], [46,47], [46,50], [47,48], [47,51], [48,49],
        [48,52], [49,50], [49,53], [50,51], [50,54], [51,52],
        [51,55], [52,53], [52,56], [53,54], [53,57], [54,55],
        [54,58], [55,56], [55,59], [56,57], [56,60], [57,58],
        [57,61], [58,59], [58,62], [59,60], [59,63], [60,61],
        [60,64], [61,62], [62,63], [63,64]
    ]);
    return KRegGraphFromIndexedEdges(64, edges);
end;

FiveOrderTwoGraph := function()
    local base, edges, i;
    base := FourTrivialGraph();
    edges := ShallowCopy(base.edges);
    Append(edges, [
        [33,34], [33,35], [33,44], [33,49], [34,36], [34,47],
        [34,50], [35,36], [35,46], [35,51], [36,48], [36,52],
        [37,38], [37,39], [37,41], [37,53], [38,40], [38,42],
        [38,54], [39,40], [39,43], [39,55], [40,44], [40,56],
        [41,42], [41,45], [41,57], [42,47], [42,58], [43,44],
        [43,46], [43,59], [44,60], [45,46], [45,48], [45,61],
        [46,62], [47,48], [47,63], [48,64], [49,50], [49,57],
        [49,64], [50,51], [50,58], [51,52], [51,59], [52,53],
        [52,60], [53,54], [53,61], [54,55], [54,62], [55,56],
        [55,63], [56,57], [56,64], [57,58], [58,59], [59,60],
        [60,61], [61,62], [62,63], [63,64]
    ]);
    for i in [1 .. 32] do
        KRegAddEdge(edges, i, i + 32);
    od;
    return KRegGraphFromIndexedEdges(64, edges);
end;

SmallGraphWithAutomorphismGroup := function(G, d)
    if Size(G) = 1 then
        if d = 3 then return CubicTrivialGraph(); fi;
        if d = 4 then return FourTrivialGraph(); fi;
        if d = 5 then return FiveTrivialGraph(); fi;
    elif Size(G) = 2 then
        if d = 3 then return CubicOrderTwoGraph(); fi;
        if d = 4 then return FourOrderTwoGraph(); fi;
        if d = 5 then return FiveOrderTwoGraph(); fi;
    fi;
    Error("Small examples are only available for |G| <= 2 and d=3,4,5.");
end;

CompleteTruncationCubic := function(gamma)
    local nOld, oldEdges, darts, v, neigh, w, edges, e, i, uv;
    nOld := Length(gamma.vertices);
    oldEdges := gamma.edges;
    darts := [];
    for v in [1 .. nOld] do
        neigh := Filtered([1 .. nOld], w -> KRegEdge(v, w) in oldEdges);
        if Length(neigh) <> 3 then
            Error("CompleteTruncationCubic expects a cubic graph.");
        fi;
        for w in neigh do
            Add(darts, [v, w]);
        od;
    od;
    edges := [];
    for e in oldEdges do
        KRegAddEdge(edges, Position(darts, [e[1], e[2]]), Position(darts, [e[2], e[1]]));
    od;
    for v in [1 .. nOld] do
        neigh := Filtered([1 .. nOld], w -> KRegEdge(v, w) in oldEdges);
        for i in [1 .. 3] do
            KRegAddEdge(edges, Position(darts, [v, neigh[i]]),
                             Position(darts, [v, neigh[KRegMod1(i + 1, 3)]]));
        od;
    od;
    return KRegGraphFromIndexedEdges(Length(darts), edges);
end;

CubicGraphPaperData := function(G, gens)
    local n, N, vertices, edges, colours, elems, g, s, s1, s2, temp, i;
    if Size(G) <= 2 then
        return [SmallGraphWithAutomorphismGroup(G, 3), []];
    fi;
    n := Length(gens);
    edges := [];
    colours := [];
    elems := Elements(G);

    if n = 1 then
        N := 8;
        vertices := Concatenation(List(elems, g -> List([1 .. N], i -> [i, g])));
        s := gens[1];
        for g in elems do
            KRegAddColouredEdge(edges, colours, [1,g], [2,g], 3);
            KRegAddColouredEdge(edges, colours, [1,g], [3,g], 2);
            KRegAddColouredEdge(edges, colours, [2,g], [4,g], 2);
            KRegAddColouredEdge(edges, colours, [3,g], [4,g], 1);
            KRegAddColouredEdge(edges, colours, [3,g], [6,g], 3);
            KRegAddColouredEdge(edges, colours, [4,g], [5,g], 3);
            KRegAddColouredEdge(edges, colours, [5,g], [7,g], 1);
            KRegAddColouredEdge(edges, colours, [5,g], [8,g], 2);
            KRegAddColouredEdge(edges, colours, [6,g], [7,g], 2);
            KRegAddColouredEdge(edges, colours, [7,g], [8,g], 3);
            KRegAddColouredEdge(edges, colours, [2,g], [1,g*s], 1);
            KRegAddColouredEdge(edges, colours, [8,g], [6,g*s], 1);
        od;
        return [KRegGraphFromEdges(vertices, edges), colours];
    elif n = 2 then
        N := 6;
        vertices := Concatenation(List(elems, g -> List([1 .. N], i -> [i, g])));
        s1 := gens[1]; s2 := gens[2];
        for g in elems do
            KRegAddColouredEdge(edges, colours, [1,g], [2,g], 1);
            KRegAddColouredEdge(edges, colours, [1,g], [3,g], 3);
            KRegAddColouredEdge(edges, colours, [1,g], [4,g], 2);
            KRegAddColouredEdge(edges, colours, [2,g], [3,g], 2);
            KRegAddColouredEdge(edges, colours, [2,g], [6,g], 3);
            KRegAddColouredEdge(edges, colours, [3,g], [4,g*s1], 1);
            KRegAddColouredEdge(edges, colours, [4,g], [5,g], 3);
            KRegAddColouredEdge(edges, colours, [5,g], [6,g], 2);
            KRegAddColouredEdge(edges, colours, [5,g], [6,g*s2], 1);
        od;
        return [KRegGraphFromEdges(vertices, edges), colours];
    else
        N := 2*n + 6;
        vertices := Concatenation(List(elems, g -> List([1 .. N], i -> [i, g])));
        temp := Filtered([7 .. N], IsEvenInt);
        for g in elems do
            KRegAddColouredEdge(edges, colours, [1,g], [2,g], 2);
            KRegAddColouredEdge(edges, colours, [1,g], [3,g], 3);
            KRegAddColouredEdge(edges, colours, [1,g], [6,g], 1);
            KRegAddColouredEdge(edges, colours, [2,g], [3,g], 1);
            KRegAddColouredEdge(edges, colours, [2,g], [4,g], 3);
            KRegAddColouredEdge(edges, colours, [3,g], [7,g], 2);
            KRegAddColouredEdge(edges, colours, [4,g], [5,g], 1);
            KRegAddColouredEdge(edges, colours, [4,g], [6,g], 2);
            KRegAddColouredEdge(edges, colours, [5,g], [7,g], 3);
            KRegAddColouredEdge(edges, colours, [5,g], [8,g], 2);
            KRegAddColouredEdge(edges, colours, [6,g], [N,g], 3);
            for i in [8 .. N - 1] do
                if IsEvenInt(i) then
                    KRegAddColouredEdge(edges, colours, [i,g], [i+1,g], 3);
                else
                    KRegAddColouredEdge(edges, colours, [i,g], [i+1,g], 2);
                fi;
            od;
            for i in [1 .. Length(temp)] do
                KRegAddColouredEdge(edges, colours, [temp[i]-1,g], [temp[i],g*gens[i]], 1);
            od;
        od;
        return [KRegGraphFromEdges(vertices, edges), colours];
    fi;
end;

FourRegularGraphPaperData := function(G, gens)
    local data, cubicColours, n, N, elems, vertices, edges, colours, g, i, j, j1, j2, ce, u, v, c;
    if Size(G) <= 2 then
        return [SmallGraphWithAutomorphismGroup(G, 4), []];
    fi;
    data := CubicGraphPaperData(G, gens);
    cubicColours := data[2];
    n := Length(gens);
    if n = 1 then N := 8; elif n = 2 then N := 6; else N := 2*n + 6; fi;
    elems := Elements(G);
    vertices := Concatenation(List(elems, g -> Concatenation(List([1, 2], a ->
        Concatenation(List([1 .. N], i -> List([1 .. 3], j -> [a, i, j, g])))))));
    edges := [];
    colours := [];

    for g in elems do
        for i in [1 .. N] do
            for j1 in [1 .. 3] do
                for j2 in [j1 + 1 .. 3] do
                    KRegAddColouredEdge(edges, colours, [1,i,j1,g], [1,i,j2,g], KRegMissingColour3(j1, j2));
                od;
            od;
        od;
    od;
    for ce in cubicColours do
        u := ce[1]; v := ce[2]; c := ce[3];
        KRegAddColouredEdge(edges, colours, [1,u[1],c,u[2]], [1,v[1],c,v[2]], c);
    od;
    for g in elems do
        for i in [1 .. N / 2] do
            KRegAddColouredEdge(edges, colours, [2,2*i-1,1,g], [2,2*i-1,2,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,3,g], [2,2*i,1,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i,2,g], [2,2*i,3,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i,1,g], [2,2*i,2,g], 2);
            KRegAddColouredEdge(edges, colours, [2,2*i,3,g], [2,KRegMod1(2*i+1,N),1,g], 2);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,2,g], [2,2*i-1,3,g], 2);
            for j in [1 .. 3] do
                KRegAddColouredEdge(edges, colours, [2,i,j,g], [2,N/2+i,j,g], 3);
            od;
        od;
        for i in [1 .. N] do
            for j in [1 .. 3] do
                KRegAddColouredEdge(edges, colours, [1,i,j,g], [2,i,j,g], 4);
            od;
        od;
    od;
    return [KRegGraphFromEdges(vertices, edges), colours];
end;

FiveRegularGraphPaperData := function(G, gens)
    local data, fourColours, n, N3, N4, elems, relabel4, vertices, edges, colours,
          g, i, j, ce, u, v, c, pair, p;
    if Size(G) <= 2 then
        return [SmallGraphWithAutomorphismGroup(G, 5), []];
    fi;
    data := FourRegularGraphPaperData(G, gens);
    fourColours := data[2];
    n := Length(gens);
    if n = 1 then N3 := 8; elif n = 2 then N3 := 6; else N3 := 2*n + 6; fi;
    N4 := 6*N3;
    elems := Elements(G);
    relabel4 := function(v)
        if v[1] = 1 then
            return [6*(v[2]-1) + v[3], v[4]];
        fi;
        return [6*(v[2]-1) + 3 + v[3], v[4]];
    end;
    vertices := Concatenation(List(elems, g -> Concatenation(List([1, 2], a ->
        Concatenation(List([1 .. N4], i -> List([1 .. 5], j -> [a, i, j, g])))))));
    edges := [];
    colours := [];

    for g in elems do
        for i in [1 .. N4] do
            for pair in [[1,2], [2,3], [3,4], [1,4]] do
                c := KRegMissingColour4Cycle(pair[1], pair[2]);
                KRegAddColouredEdge(edges, colours, [1,i,pair[1],g], [1,i,pair[2],g], c);
            od;
        od;
    od;
    for ce in fourColours do
        u := relabel4(ce[1]); v := relabel4(ce[2]); c := ce[3];
        KRegAddColouredEdge(edges, colours, [1,u[1],c,u[2]], [1,v[1],c,v[2]], c);
    od;
    for g in elems do
        for i in [1 .. N4] do
            for j in [1 .. 4] do
                KRegAddColouredEdge(edges, colours, [1,i,j,g], [1,i,5,g], KRegStarColour5(j));
            od;
        od;
    od;
    for g in elems do
        for i in [1 .. N4 / 2] do
            KRegAddColouredEdge(edges, colours, [2,2*i-1,1,g], [2,2*i-1,2,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,3,g], [2,2*i-1,4,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,5,g], [2,2*i,1,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i,2,g], [2,2*i,3,g], 1);
            KRegAddColouredEdge(edges, colours, [2,2*i,4,g], [2,2*i,5,g], 1);
            for j in [1 .. 5] do
                KRegAddColouredEdge(edges, colours, [2,2*i-1,j,g], [2,2*i,j,g], 2);
            od;
            KRegAddColouredEdge(edges, colours, [2,2*i,1,g], [2,2*i,2,g], 3);
            KRegAddColouredEdge(edges, colours, [2,2*i,3,g], [2,2*i,4,g], 3);
            KRegAddColouredEdge(edges, colours, [2,2*i,5,g], [2,KRegMod1(2*i+1,N4),1,g], 3);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,2,g], [2,2*i-1,3,g], 3);
            KRegAddColouredEdge(edges, colours, [2,2*i-1,4,g], [2,2*i-1,5,g], 3);
            for j in [1 .. 5] do
                KRegAddColouredEdge(edges, colours, [2,2*i,j,g], [2,KRegMod1(2*i+1,N4),j,g], 4);
            od;
        od;
        for i in [1 .. N4] do
            for j in [1 .. 5] do
                KRegAddColouredEdge(edges, colours, [1,i,j,g], [2,i,j,g], 5);
            od;
        od;
    od;
    return [KRegGraphFromEdges(vertices, edges), colours];
end;

CartesianProductGraph := function(gamma1, gamma2)
    local n1, n2, vertices, idx, edges, e, i, j;
    n1 := Length(gamma1.vertices);
    n2 := Length(gamma2.vertices);
    vertices := [1 .. n1*n2];
    idx := function(i, j) return (i - 1)*n2 + j; end;
    edges := [];
    for e in gamma1.edges do
        for j in [1 .. n2] do
            KRegAddEdge(edges, idx(e[1], j), idx(e[2], j));
        od;
    od;
    for e in gamma2.edges do
        for i in [1 .. n1] do
            KRegAddEdge(edges, idx(i, e[1]), idx(i, e[2]));
        od;
    od;
    return KRegGraphFromIndexedEdges(n1*n2, edges);
end;

KRegularGraphRecordWithGivenAutomorphismGroup := function(G, gens, k)
    local d0, ell, gamma, data, aux, i;
    if k < 3 then
        Error("The degree k must be at least 3.");
    fi;
    if k mod 3 = 0 then
        d0 := 3; ell := (k - 3) / 3;
    elif k mod 3 = 1 then
        d0 := 4; ell := (k - 4) / 3;
    else
        d0 := 5; ell := (k - 5) / 3;
    fi;
    if Size(G) <= 2 then
        gamma := SmallGraphWithAutomorphismGroup(G, d0);
    elif d0 = 3 then
        data := CubicGraphPaperData(G, gens); gamma := data[1];
    elif d0 = 4 then
        data := FourRegularGraphPaperData(G, gens); gamma := data[1];
    else
        data := FiveRegularGraphPaperData(G, gens); gamma := data[1];
    fi;
    aux := CompleteTruncationCubic(CubicTrivialGraph());
    for i in [1 .. ell] do
        gamma := CartesianProductGraph(gamma, aux);
        aux := CompleteTruncationCubic(aux);
    od;
    return gamma;
end;

KRegularGraphWithGivenAutomorphismGroup := function(G, gens, k)
    return KRegToDigraph(KRegularGraphRecordWithGivenAutomorphismGroup(G, gens, k));
end;

GraphDegrees := function(gamma)
    local degs, e;
    degs := List([1 .. Length(gamma.vertices)], i -> 0);
    for e in gamma.edges do
        degs[e[1]] := degs[e[1]] + 1;
        degs[e[2]] := degs[e[2]] + 1;
    od;
    return degs;
end;
