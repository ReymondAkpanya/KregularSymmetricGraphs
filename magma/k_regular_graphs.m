/* Magma implementation of the regular graph constructions from the paper. */

Mod1 := function(i, n)
    return ((i - 1) mod n) + 1;
end function;

AppendEdge := procedure(~edges, u, v)
    if u ne v then
        Append(~edges, {u, v});
    end if;
end procedure;

AppendColouredEdge := procedure(~edges, ~colours, u, v, c)
    if u ne v then
        Append(~edges, {u, v});
        Append(~colours, <u, v, c>);
    end if;
end procedure;

MissingColour3 := function(a, b)
    return Rep({1, 2, 3} diff {a, b});
end function;

MissingColour4Cycle := function(a, b)
    pair := {a, b};
    if pair eq {2, 3} then
        return 1;
    elif pair eq {3, 4} then
        return 2;
    elif pair eq {1, 4} then
        return 3;
    elif pair eq {1, 2} then
        return 4;
    else
        error "The pair does not occur in the local 4-cycle.";
    end if;
end function;

StarColour5 := function(j)
    if j eq 1 then
        return 2;
    elif j eq 2 then
        return 3;
    elif j eq 3 then
        return 4;
    elif j eq 4 then
        return 1;
    else
        error "Star colour is only defined for j=1..4.";
    end if;
end function;

GraphFromEdges := function(vertices, edges)
    return Graph<Seqset(vertices) | Seqset(edges)>;
end function;

CubicTrivialGraph := function()
    edges := [
        {1,3}, {1,10}, {1,12}, {2,3}, {2,9}, {2,13}, {3,11},
        {4,5}, {4,6}, {4,8}, {5,7}, {5,9}, {6,7}, {6,10},
        {7,14}, {8,9}, {8,11}, {10,11}, {12,13}, {12,14},
        {13,14}
    ];
    return Graph<{1 .. 14} | Seqset(edges)>;
end function;

CubicOrderTwoGraph := function()
    edges := [
        {1,3}, {1,9}, {1,11}, {2,3}, {2,8}, {2,12}, {3,10},
        {4,5}, {4,6}, {4,7}, {5,8}, {5,15}, {6,9}, {6,14},
        {7,8}, {7,10}, {9,10}, {11,12}, {11,13}, {12,13},
        {13,16}, {14,15}, {14,16}, {15,16}
    ];
    return Graph<{1 .. 16} | Seqset(edges)>;
end function;

FourTrivialGraph := function()
    edges := [
        {1,2}, {1,3}, {1,12}, {1,17}, {2,4}, {2,15}, {2,18},
        {3,4}, {3,14}, {3,19}, {4,16}, {4,20}, {5,6}, {5,7},
        {5,9}, {5,21}, {6,8}, {6,10}, {6,22}, {7,8}, {7,11},
        {7,23}, {8,12}, {8,24}, {9,10}, {9,13}, {9,25},
        {10,15}, {10,26}, {11,12}, {11,14}, {11,27}, {12,28},
        {13,14}, {13,16}, {13,29}, {14,30}, {15,16}, {15,31},
        {16,32}, {17,18}, {17,25}, {17,32}, {18,19}, {18,26},
        {19,20}, {19,27}, {20,21}, {20,28}, {21,22}, {21,29},
        {22,23}, {22,30}, {23,24}, {23,31}, {24,25}, {24,32},
        {25,26}, {26,27}, {27,28}, {28,29}, {29,30}, {30,31},
        {31,32}
    ];
    return Graph<{1 .. 32} | Seqset(edges)>;
end function;

FourOrderTwoGraph := function()
    edges := [
        {1,3}, {1,10}, {1,12}, {1,15}, {2,3}, {2,9}, {2,13},
        {2,16}, {3,11}, {3,17}, {4,5}, {4,6}, {4,8}, {4,18},
        {5,7}, {5,9}, {5,19}, {6,7}, {6,10}, {6,20}, {7,14},
        {7,21}, {8,9}, {8,11}, {8,22}, {9,23}, {10,11},
        {10,24}, {11,25}, {12,13}, {12,14}, {12,26}, {13,14},
        {13,27}, {14,28}, {15,17}, {15,24}, {15,26}, {16,17},
        {16,23}, {16,27}, {17,25}, {18,19}, {18,20}, {18,22},
        {19,21}, {19,23}, {20,21}, {20,24}, {21,28}, {22,23},
        {22,25}, {24,25}, {26,27}, {26,28}, {27,28}
    ];
    return Graph<{1 .. 28} | Seqset(edges)>;
end function;

FiveTrivialGraph := function()
    base := FourTrivialGraph();
    vertices := [1 .. 64];
    edges := [{Index(v) : v in EndVertices(e)} : e in Edges(base)];
    for i in [1 .. 32] do
        AppendEdge(~edges, i, i + 32);
    end for;
    edges cat:= [
        {33,34}, {33,37}, {33,61}, {33,64}, {34,35}, {34,38},
        {34,62}, {35,36}, {35,39}, {35,63}, {36,37}, {36,40},
        {36,64}, {37,38}, {37,41}, {38,39}, {38,42}, {39,40},
        {39,43}, {40,41}, {40,44}, {41,42}, {41,45}, {42,43},
        {42,46}, {43,44}, {43,47}, {44,45}, {44,48}, {45,46},
        {45,49}, {46,47}, {46,50}, {47,48}, {47,51}, {48,49},
        {48,52}, {49,50}, {49,53}, {50,51}, {50,54}, {51,52},
        {51,55}, {52,53}, {52,56}, {53,54}, {53,57}, {54,55},
        {54,58}, {55,56}, {55,59}, {56,57}, {56,60}, {57,58},
        {57,61}, {58,59}, {58,62}, {59,60}, {59,63}, {60,61},
        {60,64}, {61,62}, {62,63}, {63,64}
    ];
    return Graph<Seqset(vertices) | Seqset(edges)>;
end function;

FiveOrderTwoGraph := function()
    base := FourTrivialGraph();
    edges := [{Index(v) : v in EndVertices(e)} : e in Edges(base)];
    extra := [
        {33,34}, {33,35}, {33,44}, {33,49}, {34,36}, {34,47},
        {34,50}, {35,36}, {35,46}, {35,51}, {36,48}, {36,52},
        {37,38}, {37,39}, {37,41}, {37,53}, {38,40}, {38,42},
        {38,54}, {39,40}, {39,43}, {39,55}, {40,44}, {40,56},
        {41,42}, {41,45}, {41,57}, {42,47}, {42,58}, {43,44},
        {43,46}, {43,59}, {44,60}, {45,46}, {45,48}, {45,61},
        {46,62}, {47,48}, {47,63}, {48,64}, {49,50}, {49,57},
        {49,64}, {50,51}, {50,58}, {51,52}, {51,59}, {52,53},
        {52,60}, {53,54}, {53,61}, {54,55}, {54,62}, {55,56},
        {55,63}, {56,57}, {56,64}, {57,58}, {58,59}, {59,60},
        {60,61}, {61,62}, {62,63}, {63,64}
    ];
    edges cat:= extra;
    for i in [1 .. 32] do
        AppendEdge(~edges, i, i + 32);
    end for;
    return Graph<{1 .. 64} | Seqset(edges)>;
end function;

SmallGraphWithAutomorphismGroup := function(G, d)
    if #G eq 1 then
        if d eq 3 then
            return CubicTrivialGraph();
        elif d eq 4 then
            return FourTrivialGraph();
        elif d eq 5 then
            return FiveTrivialGraph();
        end if;
    elif #G eq 2 then
        if d eq 3 then
            return CubicOrderTwoGraph();
        elif d eq 4 then
            return FourOrderTwoGraph();
        elif d eq 5 then
            return FiveOrderTwoGraph();
        end if;
    end if;
    error "Small examples are only available for |G| <= 2 and d=3,4,5.";
end function;

CompleteTruncationCubic := function(gamma)
    oldVertices := Setseq(Support(gamma));
    oldEdges := {{Index(v) : v in EndVertices(e)} : e in Edges(gamma)};
    nOld := #oldVertices;

    darts := [];
    for v in [1 .. nOld] do
        neigh := [w : w in [1 .. nOld] | {v, w} in oldEdges];
        if #neigh ne 3 then
            error "CompleteTruncationCubic expects a cubic graph.";
        end if;
        for w in neigh do
            Append(~darts, <v, w>);
        end for;
    end for;

    phi := map<Seqset(darts) -> {1 .. #darts} | x :-> Position(darts, x)>;
    edges := [];

    for e in oldEdges do
        uv := Setseq(e);
        AppendEdge(~edges, phi(<uv[1], uv[2]>), phi(<uv[2], uv[1]>));
    end for;

    for v in [1 .. nOld] do
        neigh := [w : w in [1 .. nOld] | {v, w} in oldEdges];
        for i in [1 .. 3] do
            AppendEdge(~edges, phi(<v, neigh[i]>), phi(<v, neigh[Mod1(i + 1, 3)]>));
        end for;
    end for;

    return Graph<{1 .. #darts} | Seqset(edges)>;
end function;

CubicGraphPaperData := function(G, gens)
    if #G le 2 then
        gamma := SmallGraphWithAutomorphismGroup(G, 3);
        return gamma, [];
    end if;

    n := #gens;
    edges := [];
    colours := [];

    if n eq 1 then
        N := 8;
        vertices := [<i, g> : g in G, i in [1 .. N]];
        s := gens[1];
        for g in G do
            AppendColouredEdge(~edges, ~colours, <1,g>, <2,g>, 3);
            AppendColouredEdge(~edges, ~colours, <1,g>, <3,g>, 2);
            AppendColouredEdge(~edges, ~colours, <2,g>, <4,g>, 2);
            AppendColouredEdge(~edges, ~colours, <3,g>, <4,g>, 1);
            AppendColouredEdge(~edges, ~colours, <3,g>, <6,g>, 3);
            AppendColouredEdge(~edges, ~colours, <4,g>, <5,g>, 3);
            AppendColouredEdge(~edges, ~colours, <5,g>, <7,g>, 1);
            AppendColouredEdge(~edges, ~colours, <5,g>, <8,g>, 2);
            AppendColouredEdge(~edges, ~colours, <6,g>, <7,g>, 2);
            AppendColouredEdge(~edges, ~colours, <7,g>, <8,g>, 3);
            AppendColouredEdge(~edges, ~colours, <2,g>, <1,g*s>, 1);
            AppendColouredEdge(~edges, ~colours, <8,g>, <6,g*s>, 1);
        end for;
        return GraphFromEdges(vertices, edges), colours;

    elif n eq 2 then
        N := 6;
        vertices := [<i, g> : g in G, i in [1 .. N]];
        s1 := gens[1];
        s2 := gens[2];
        for g in G do
            AppendColouredEdge(~edges, ~colours, <1,g>, <2,g>, 1);
            AppendColouredEdge(~edges, ~colours, <1,g>, <3,g>, 3);
            AppendColouredEdge(~edges, ~colours, <1,g>, <4,g>, 2);
            AppendColouredEdge(~edges, ~colours, <2,g>, <3,g>, 2);
            AppendColouredEdge(~edges, ~colours, <2,g>, <6,g>, 3);
            AppendColouredEdge(~edges, ~colours, <3,g>, <4,g*s1>, 1);
            AppendColouredEdge(~edges, ~colours, <4,g>, <5,g>, 3);
            AppendColouredEdge(~edges, ~colours, <5,g>, <6,g>, 2);
            AppendColouredEdge(~edges, ~colours, <5,g>, <6,g*s2>, 1);
        end for;
        return GraphFromEdges(vertices, edges), colours;

    else
        N := 2*n + 6;
        vertices := [<i, g> : g in G, i in [1 .. N]];
        temp := [i : i in [7 .. N] | IsEven(i)];
        for g in G do
            AppendColouredEdge(~edges, ~colours, <1,g>, <2,g>, 2);
            AppendColouredEdge(~edges, ~colours, <1,g>, <3,g>, 3);
            AppendColouredEdge(~edges, ~colours, <1,g>, <6,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,g>, <3,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,g>, <4,g>, 3);
            AppendColouredEdge(~edges, ~colours, <3,g>, <7,g>, 2);
            AppendColouredEdge(~edges, ~colours, <4,g>, <5,g>, 1);
            AppendColouredEdge(~edges, ~colours, <4,g>, <6,g>, 2);
            AppendColouredEdge(~edges, ~colours, <5,g>, <7,g>, 3);
            AppendColouredEdge(~edges, ~colours, <5,g>, <8,g>, 2);
            AppendColouredEdge(~edges, ~colours, <6,g>, <N,g>, 3);

            for i in [8 .. N - 1] do
                if IsEven(i) then
                    AppendColouredEdge(~edges, ~colours, <i,g>, <i+1,g>, 3);
                else
                    AppendColouredEdge(~edges, ~colours, <i,g>, <i+1,g>, 2);
                end if;
            end for;

            for i in [1 .. #temp] do
                AppendColouredEdge(~edges, ~colours, <temp[i]-1,g>, <temp[i],g*gens[i]>, 1);
            end for;
        end for;
        return GraphFromEdges(vertices, edges), colours;
    end if;
end function;

FourRegularGraphPaperData := function(G, gens)
    if #G le 2 then
        gamma := SmallGraphWithAutomorphismGroup(G, 4);
        return gamma, [];
    end if;

    cubic, cubicColours := CubicGraphPaperData(G, gens);
    n := #gens;
    if n eq 1 then
        N := 8;
    elif n eq 2 then
        N := 6;
    else
        N := 2*n + 6;
    end if;

    vertices := [<a, i, j, g> : a in [1, 2], i in [1 .. N], j in [1 .. 3], g in G];
    edges := [];
    colours := [];

    for g in G do
        for i in [1 .. N] do
            for j1 in [1 .. 3] do
                for j2 in [j1 + 1 .. 3] do
                    AppendColouredEdge(~edges, ~colours, <1,i,j1,g>, <1,i,j2,g>, MissingColour3(j1, j2));
                end for;
            end for;
        end for;
    end for;

    for ce in cubicColours do
        u := ce[1];
        v := ce[2];
        c := ce[3];
        AppendColouredEdge(~edges, ~colours, <1,u[1],c,u[2]>, <1,v[1],c,v[2]>, c);
    end for;

    for g in G do
        for i in [1 .. N div 2] do
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,1,g>, <2,2*i-1,2,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,3,g>, <2,2*i,1,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i,2,g>, <2,2*i,3,g>, 1);

            AppendColouredEdge(~edges, ~colours, <2,2*i,1,g>, <2,2*i,2,g>, 2);
            AppendColouredEdge(~edges, ~colours, <2,2*i,3,g>, <2,Mod1(2*i+1,N),1,g>, 2);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,2,g>, <2,2*i-1,3,g>, 2);

            for j in [1 .. 3] do
                AppendColouredEdge(~edges, ~colours, <2,i,j,g>, <2,N div 2 + i,j,g>, 3);
            end for;
        end for;

        for i in [1 .. N] do
            for j in [1 .. 3] do
                AppendColouredEdge(~edges, ~colours, <1,i,j,g>, <2,i,j,g>, 4);
            end for;
        end for;
    end for;

    return GraphFromEdges(vertices, edges), colours;
end function;

FiveRegularGraphPaperData := function(G, gens)
    if #G le 2 then
        gamma := SmallGraphWithAutomorphismGroup(G, 5);
        return gamma, [];
    end if;

    four, fourColours := FourRegularGraphPaperData(G, gens);
    n := #gens;
    if n eq 1 then
        N3 := 8;
    elif n eq 2 then
        N3 := 6;
    else
        N3 := 2*n + 6;
    end if;
    N4 := 6*N3;

    Relabel4 := function(v)
        if v[1] eq 1 then
            return <6*(v[2]-1) + v[3], v[4]>;
        else
            return <6*(v[2]-1) + 3 + v[3], v[4]>;
        end if;
    end function;

    vertices := [<a, i, j, g> : a in [1, 2], i in [1 .. N4], j in [1 .. 5], g in G];
    edges := [];
    colours := [];

    for g in G do
        for i in [1 .. N4] do
            localPairs := [{1,2}, {2,3}, {3,4}, {1,4}];
            for pair in localPairs do
                p := Setseq(pair);
                c := MissingColour4Cycle(p[1], p[2]);
                AppendColouredEdge(~edges, ~colours, <1,i,p[1],g>, <1,i,p[2],g>, c);
            end for;
        end for;
    end for;

    for ce in fourColours do
        u := Relabel4(ce[1]);
        v := Relabel4(ce[2]);
        c := ce[3];
        AppendColouredEdge(~edges, ~colours, <1,u[1],c,u[2]>, <1,v[1],c,v[2]>, c);
    end for;

    for g in G do
        for i in [1 .. N4] do
            for j in [1 .. 4] do
                AppendColouredEdge(~edges, ~colours, <1,i,j,g>, <1,i,5,g>, StarColour5(j));
            end for;
        end for;
    end for;

    for g in G do
        for i in [1 .. N4 div 2] do
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,1,g>, <2,2*i-1,2,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,3,g>, <2,2*i-1,4,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,5,g>, <2,2*i,1,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i,2,g>, <2,2*i,3,g>, 1);
            AppendColouredEdge(~edges, ~colours, <2,2*i,4,g>, <2,2*i,5,g>, 1);

            for j in [1 .. 5] do
                AppendColouredEdge(~edges, ~colours, <2,2*i-1,j,g>, <2,2*i,j,g>, 2);
            end for;

            AppendColouredEdge(~edges, ~colours, <2,2*i,1,g>, <2,2*i,2,g>, 3);
            AppendColouredEdge(~edges, ~colours, <2,2*i,3,g>, <2,2*i,4,g>, 3);
            AppendColouredEdge(~edges, ~colours, <2,2*i,5,g>, <2,Mod1(2*i+1,N4),1,g>, 3);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,2,g>, <2,2*i-1,3,g>, 3);
            AppendColouredEdge(~edges, ~colours, <2,2*i-1,4,g>, <2,2*i-1,5,g>, 3);

            for j in [1 .. 5] do
                AppendColouredEdge(~edges, ~colours, <2,2*i,j,g>, <2,Mod1(2*i+1,N4),j,g>, 4);
            end for;
        end for;

        for i in [1 .. N4] do
            for j in [1 .. 5] do
                AppendColouredEdge(~edges, ~colours, <1,i,j,g>, <2,i,j,g>, 5);
            end for;
        end for;
    end for;

    return GraphFromEdges(vertices, edges), colours;
end function;

KRegularGraphWithGivenAutomorphismGroup := function(G, gens, k)
    if k lt 3 then
        error "The degree k must be at least 3.";
    end if;

    if k mod 3 eq 0 then
        d0 := 3;
        ell := (k - 3) div 3;
    elif k mod 3 eq 1 then
        d0 := 4;
        ell := (k - 4) div 3;
    else
        d0 := 5;
        ell := (k - 5) div 3;
    end if;

    if #G le 2 then
        gamma := SmallGraphWithAutomorphismGroup(G, d0);
    elif d0 eq 3 then
        gamma, colours := CubicGraphPaperData(G, gens);
    elif d0 eq 4 then
        gamma, colours := FourRegularGraphPaperData(G, gens);
    else
        gamma, colours := FiveRegularGraphPaperData(G, gens);
    end if;

    aux := CompleteTruncationCubic(CubicTrivialGraph());
    for i in [1 .. ell] do
        gamma := CartesianProduct(gamma, aux);
        aux := CompleteTruncationCubic(aux);
    end for;

    return gamma;
end function;
