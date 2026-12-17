# Regular graphs with small automorphism groups

The four graphs from the paper's appendix, each given by the colour classes of a
proper, Aut-invariant `d`-edge-colouring.

| Graph | Degree | Vertices | `|Aut|` |
|---|---|---|---|
| `Gamma1` | 3 | 14 | 1 |
| `Gamma2` | 3 | 16 | 2 |
| `Gamma3` | 4 | 32 | 1 |
| `Gamma4` | 5 | 64 | 1 |

All four are prime. `appendix_graphs.g` (GAP) and `appendix_graphs.m` (Magma) define
`Gamma1`–`Gamma4` and provide `VerifyAppendixExamples()`, which checks regularity, the
colouring and the automorphism group order. `graphs.json` holds the same data.

```bash
gap -q -c 'Read("small_automorphism_graphs/appendix_graphs.g");; VerifyAppendixExamples(); QUIT;'
echo 'load "small_automorphism_graphs/appendix_graphs.m"; VerifyAppendixExamples(); quit;' | magma -b
```
