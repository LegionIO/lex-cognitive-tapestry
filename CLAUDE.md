# lex-cognitive-tapestry

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`
- **Gem**: `lex-cognitive-tapestry`
- **Version**: 0.1.0
- **Namespace**: `Legion::Extensions::CognitiveTapestry`

## Purpose

Models cognitive narrative construction as a weaving metaphor. Individual cognitive elements (threads) of five types — experience, belief, memory, emotion, narrative — are spun and then woven into tapestries (structured compositions). Each tapestry has a pattern, capacity, and coherence score. Threads carry strength, type, domain, and content; they can reinforce, fray, and eventually snap. The model represents how an agent's sense of identity and story is constructed from heterogeneous cognitive strands.

## Gem Info

- **Gemspec**: `lex-cognitive-tapestry.gemspec`
- **Require**: `lex-cognitive-tapestry`
- **Ruby**: >= 3.4
- **License**: MIT
- **Homepage**: https://github.com/LegionIO/lex-cognitive-tapestry

## File Structure

```
lib/legion/extensions/cognitive_tapestry/
  version.rb
  helpers/
    constants.rb     # Thread types, weave patterns, integrity/complexity label tables
    thread.rb        # Thread class — one cognitive strand
    tapestry.rb      # Tapestry class — a structured composition of threads
    loom_engine.rb   # LoomEngine — registry and operations for threads and tapestries
  runners/
    cognitive_tapestry.rb  # Runner module — public API (extend self)
  client.rb
```

## Key Constants

| Constant | Value | Meaning |
|---|---|---|
| `MAX_THREADS` | 500 | Hard cap on spun threads (raises if exceeded) |
| `MAX_TAPESTRIES` | 50 | Hard cap on tapestries (raises if exceeded) |
| `TENSION_RATE` | 0.05 | Strength increase per `reinforce!` call |
| `FRAY_RATE` | 0.03 | Strength decrease per `fray!` call |

`THREAD_TYPES`: `[:experience, :belief, :memory, :emotion, :narrative]`

`WEAVE_PATTERNS`: `[:plain, :twill, :satin, :brocade]` (invalid pattern raises `ArgumentError`)

Default thread colors by type: `experience` = `:gold`, `belief` = `:silver`, `memory` = `:blue`, `emotion` = `:crimson`, `narrative` = `:violet`, others = `:grey`

Pattern coherence factors (used in `coherence_score`): `plain` = 0.6, `twill` = 0.7, `satin` = 0.8, `brocade` = 1.0

Integrity labels: `0.9+` = `:masterwork`, `0.7..0.9` = `:sturdy`, `0.5..0.7` = `:woven`, `0.3..0.5` = `:fraying`, `0.1..0.3` = `:tattered`, `<0.1` = `:rags`

## Key Classes

### `Helpers::Thread`

One cognitive strand.

- `reinforce!(rate:)` — increases strength by rate (default `TENSION_RATE`)
- `fray!(rate:)` — decreases strength by rate (default `FRAY_RATE`)
- `snap?` — strength <= 0.0
- `taut?` — strength >= 0.9
- `woven?` / `loose?` — whether the thread is assigned to a tapestry
- `woven_into!(tapestry_id)` / `unwoven!` — sets/clears `@tapestry_id`
- `thread_integrity` — integrity label for current strength
- Invalid `thread_type` raises `ArgumentError`

### `Helpers::Tapestry`

A structured composition holding thread references.

- `weave_thread(thread_id)` — adds thread ID; returns false if already present or full
- `unravel_thread(thread_id)` — removes thread ID
- `completeness` — `thread_ids.size / capacity` as float
- `coherence_score(threads)` — formula: `avg_strength * 0.5 + type_diversity * 0.3 + pattern_factor * 0.2`
- `fraying?(threads)` — average strength of placed threads < 0.3
- `masterwork?(threads)` — average strength >= 0.9 and completeness >= 0.9
- `completeness_label` — integrity label for completeness ratio
- `complexity_label(threads)` — complexity label for coherence score
- Invalid `pattern` raises `ArgumentError`

### `Helpers::LoomEngine`

Registry and coordination layer.

- `spin_thread(thread_type:, domain:, content:, strength:, color:)` — creates Thread; raises if at `MAX_THREADS`
- `create_tapestry(name:, pattern:, capacity:)` — creates Tapestry; raises if at `MAX_TAPESTRIES`
- `weave(thread_id:, tapestry_id:)` — assigns thread to tapestry; raises if thread already woven or tapestry full
- `unravel(thread_id:, tapestry_id:)` — removes thread from tapestry
- `fray_all!(rate:)` — frays all threads; returns count of snapped threads
- `most_complete(limit:)` / `most_coherent(limit:)` — sorted tapestry lists
- `thread_inventory` — counts per thread type
- `tapestry_report` — aggregate report with thread counts, fraying count, avg completeness
- `loose_threads` — threads not yet woven into any tapestry

## Runners

Module: `Legion::Extensions::CognitiveTapestry::Runners::CognitiveTapestry` (uses `extend self`)

| Runner | Key Args | Returns |
|---|---|---|
| `spin_thread` | `thread_type:`, `domain:`, `content:`, `strength:`, `color:` | `{ success:, thread: }` |
| `create_tapestry` | `name:`, `pattern:`, `capacity:` | `{ success:, tapestry: }` |
| `weave` | `thread_id:`, `tapestry_id:` | `{ success:, thread: }` |
| `list_tapestries` | `pattern:`, `fraying_only:` (both optional) | `{ success:, tapestries:, count: }` |
| `loom_status` | — | `{ success:, report: }` from `engine.tapestry_report` |

All runners accept optional `engine:` keyword. The runner uses `extend self`.

## Integration Points

- No actors defined; fraying and reinforcement must be triggered externally
- Thread `content` is stored as a string (`to_s`)
- `list_tapestries(fraying_only: true)` identifies narrative structures under stress
- Can be coupled with `lex-memory` — memory traces can map to `:memory` thread types
- All state is in-memory per `LoomEngine` instance

## Development Notes

- `LoomEngine#weave` returns the thread object (not a result hash); the runner wraps it in `{ success: true, thread: t.to_h }`
- The runners rescue `ArgumentError` and return `{ success: false, error: e.message }` for invalid inputs
- `Tapestry#age!` and `Tapestry#repair!` return the rate value but do not mutate state — they are effectively stub methods in the current implementation
- `Thread` module name shadows Ruby's built-in `Thread`; requires careful namespace use (qualified as `CognitiveTapestry::Helpers::Thread` in engine)
- `LoomEngine#fray_all!` counts threads with `strength <= 0.0` as snapped but does NOT remove them from the registry
