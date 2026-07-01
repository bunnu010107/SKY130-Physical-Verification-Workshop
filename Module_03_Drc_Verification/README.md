# Module 03 — DRC Verification Suite

This module contains a collection of layout exercises designed to test and verify compliance with SkyWater 130nm manufacturing rules.

## Exercises
| File | Rule Tested |
|------|-------------|
| `width_check.mag` | Minimum metal width |
| `spacing_check.mag` | Minimum metal spacing |
| `min_area.mag` | Minimum feature area |
| `via_overlap.mag` | Via enclosure |
| `density_check.mag` | Metal density |
| `well_rule.mag` | N-well rules |
| `via_stack_a.mag` / `via_stack_b.mag` | Via stacking |
| `poly_spacing.mag` | Poly spacing |

## Scripts
- `scripts/run_drc.sh` — Automated DRC runner
- `scripts/run_standard_drc.py` — Python DRC wrapper

## Resources
Screenshots from both workshop repositories are included in `../Resources/Module_03/`.
