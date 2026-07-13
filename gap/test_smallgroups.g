# SmallGroups tests for the GAP/Digraphs implementation.
# Run from the repository root with: gap -q gap/test_smallgroups.g

KREG_FILE := "gap/k_regular_graphs.g";
MAX_GROUP_ORDER := 12;
MAX_GRAPH_VERTICES := 5000;
MAX_GROUPS_PER_ORDER := fail;  # set to an integer to sample only first ids
K_VALUES := [3 .. 10];

Read(KREG_FILE);
LoadPackage("smallgrp");

BaseVertexEstimate := function(G, gens, d0)
    local order, n, N;
    order := Size(G);
    if order = 1 then
        if d0 = 3 then return 14; fi;
        if d0 = 4 then return 32; fi;
        if d0 = 5 then return 64; fi;
    elif order = 2 then
        if d0 = 3 then return 16; fi;
        if d0 = 4 then return 28; fi;
        if d0 = 5 then return 64; fi;
    fi;

    n := Length(gens);
    if n = 1 then
        N := 8;
    elif n = 2 then
        N := 6;
    else
        N := 2*n + 6;
    fi;

    if d0 = 3 then
        return N * order;
    elif d0 = 4 then
        return 6 * N * order;
    elif d0 = 5 then
        return 60 * N * order;
    fi;
    Error("Unexpected base degree.");
end;

VertexEstimate := function(G, gens, k)
    local d0, ell, estimate, i;
    if k mod 3 = 0 then
        d0 := 3;
        ell := (k - 3) / 3;
    elif k mod 3 = 1 then
        d0 := 4;
        ell := (k - 4) / 3;
    else
        d0 := 5;
        ell := (k - 5) / 3;
    fi;

    estimate := BaseVertexEstimate(G, gens, d0);
    for i in [1 .. ell] do
        estimate := estimate * (14 * 3^i);
    od;
    return estimate;
end;

CheckSymmetricDigraphDegree := function(digraph, k)
    local outDegrees, inDegrees;
    outDegrees := List(OutNeighbours(digraph), Length);
    inDegrees := List(InNeighbours(digraph), Length);
    return Set(outDegrees) = [k] and Set(inDegrees) = [k];
end;

TestOneCase := function(order, id, G, gens, k)
    local estimate, t0, gamma, aut, iso, okDegree, okOrder, okIso, elapsed;
    estimate := VertexEstimate(G, gens, k);
    if estimate > MAX_GRAPH_VERTICES then
        Print("SKIP order=", order, " id=", id, " k=", k,
              " estimated_vertices=", estimate, "\n");
        return rec(status := "skipped", estimate := estimate);
    fi;

    t0 := Runtime();
    gamma := KRegularGraphWithGivenAutomorphismGroup(G, gens, k);
    okDegree := CheckSymmetricDigraphDegree(gamma, k);
    aut := AutomorphismGroup(gamma);
    okOrder := Size(aut) = Size(G);
    iso := fail;
    okIso := false;
    if okOrder then
        iso := IsomorphismGroups(G, aut);
        okIso := iso <> fail;
    fi;
    elapsed := Runtime() - t0;

    if okDegree and okIso then
        Print("PASS order=", order, " id=", id, " k=", k,
              " vertices=", DigraphNrVertices(gamma),
              " arcs=", DigraphNrEdges(gamma),
              " aut_order=", Size(aut),
              " ms=", elapsed, "\n");
        return rec(status := "pass", vertices := DigraphNrVertices(gamma),
                   arcs := DigraphNrEdges(gamma), autOrder := Size(aut),
                   elapsed := elapsed);
    fi;

    Print("FAIL order=", order, " id=", id, " k=", k,
          " vertices=", DigraphNrVertices(gamma),
          " arcs=", DigraphNrEdges(gamma),
          " degree_ok=", okDegree,
          " group_order=", Size(G),
          " aut_order=", Size(aut),
          " isomorphic=", okIso,
          " ms=", elapsed, "\n");
    return rec(status := "fail", vertices := DigraphNrVertices(gamma),
               arcs := DigraphNrEdges(gamma), autOrder := Size(aut),
               degreeOk := okDegree, isoOk := okIso, elapsed := elapsed);
end;

RunSmallGroupsTests := function()
    local total, passed, failed, skipped, failures, order, nGroups, maxId, id,
          G, gens, k, result;
    total := 0;
    passed := 0;
    failed := 0;
    skipped := 0;
    failures := [];

    Print("Configuration: MAX_GROUP_ORDER=", MAX_GROUP_ORDER,
          " MAX_GRAPH_VERTICES=", MAX_GRAPH_VERTICES,
          " K_VALUES=", K_VALUES, "\n");

    for order in [1 .. MAX_GROUP_ORDER] do
        nGroups := NumberSmallGroups(order);
        if MAX_GROUPS_PER_ORDER = fail then
            maxId := nGroups;
        else
            maxId := Minimum(nGroups, MAX_GROUPS_PER_ORDER);
        fi;

        for id in [1 .. maxId] do
            G := SmallGroup(order, id);
            gens := SmallGeneratingSet(G);
            for k in K_VALUES do
                total := total + 1;
                result := TestOneCase(order, id, G, gens, k);
                if result.status = "pass" then
                    passed := passed + 1;
                elif result.status = "skip" or result.status = "skipped" then
                    skipped := skipped + 1;
                else
                    failed := failed + 1;
                    Add(failures, [order, id, k, result]);
                fi;
            od;
        od;
    od;

    Print("\nSUMMARY total=", total, " passed=", passed,
          " skipped=", skipped, " failed=", failed, "\n");
    if failed > 0 then
        Print("Failures:\n");
        for result in failures do
            Print(result, "\n");
        od;
    fi;
end;

RunSmallGroupsTests();
QUIT;
