# NFA→DFA Studio

An interactive NFA / ε-NFA to DFA converter and simulator for automata theory.

**Live:** https://automata.vishu.codes (also https://teamvishuautomata.vercel.app)

## Features

| Feature | What it does |
|---|---|
| Three input methods | Edit a transition table, paste a text definition, or type a regular expression |
| Subset construction | Rabin–Scott powerset construction with ε-closures, shown one step at a time |
| Step player | Play, pause or scrub through each step. The NFA diagram highlights the current subset and the DFA diagram builds up state by state |
| Worked equations | Each step shows `move(T,a) = δ(q₀,a) ∪ δ(q₁,a) …`, the ε-closure, and the resulting DFA state |
| Dead state | The ∅ trap state is created when needed and can be shown or hidden |
| Minimization | Moore's partition refinement (Π₀, Π₁, …) with the transition signature table for each round |
| Regex → ε-NFA | Thompson's construction. `|` or `+` for union, `*`, `?`, `ε`, parentheses |
| Simulation | Run a string on the NFA, the DFA and the minimal DFA together, one symbol at a time, with a full trace |
| Batch testing | Test many strings at once and compare accept/reject results across all three automata |
| Equivalence check | Checks every string up to a length limit (about 2,000–4,000 strings) and confirms all three automata agree |
| Language preview | Lists the shortest accepted strings |
| Exports | Copy the DFA table as LaTeX or Markdown, copy the NFA as text or JSON, download either diagram as PNG |
| Formal definitions | Writes out the 5-tuples (Q, Σ, δ, q₀, F) for the NFA, the DFA and the minimal DFA |
| Interface | Draggable states, zoom and pan, light and dark themes, works on phones, remembers your last NFA |

The app is a single HTML file with plain JavaScript. It has no dependencies, no npm and no build tools.

## Project layout

```
src/app.html     the app source (an HTML fragment)
build.sh         wraps src/app.html into a full page at docs/index.html
docs/index.html  the deployable site (already built)
vercel.json      Vercel config (serves docs/, no build step)
```

After editing `src/app.html`, rebuild with:

```bash
bash build.sh
```

## Run locally

Open `docs/index.html` in any browser. You can also serve it:

```bash
python3 -m http.server 8000 --directory docs
```

## Deploy

**Vercel** (already set up; this redeploys):

```bash
vercel deploy --prod
```

**Netlify Drop** (no account setup): open https://app.netlify.com/drop and drag the `docs` folder onto the page.

**GitHub Pages:**
1. Push this folder to a GitHub repo.
2. Go to Settings → Pages → Deploy from a branch.
3. Pick `main` and the `/docs` folder.

## Text format

```
# comments start with #
states: q0, q1, q2
alphabet: a, b
start: q0
final: q2
q0 a -> q0, q1
q0 b -> q0
q1 b -> q2
q1 eps -> q2        # ε, eps, epsilon or λ
```

## Algorithms

- **ε-closure(T):** depth-first search over ε-edges.
- **Subset construction:** breadth-first search from ε-closure({q₀}). For each unmarked subset T and symbol a, compute U = ε-closure(move(T, a)). Unseen subsets become new DFA states (named A, B, C, …). The empty subset becomes the dead state ∅. A DFA state accepts if its subset contains an NFA final state.
- **Minimization (Moore):** Π₀ = {F, Q∖F}. Split groups by the tuple (current group, group of δ(q, a) for each a) until the partition stops changing.
- **Thompson's construction:** recursive-descent parser. Concatenation merges the end state of the first fragment with the start state of the second. States are renumbered q0…qn in BFS order.
