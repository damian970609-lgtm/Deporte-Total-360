# Roadmap

## M0 — Playable prototype (in progress; first menu and data added)
- 3D field, provisional players and ball.
- Touch launch/swing loop.
- Basic score/count HUD.
- Team selection menu and team catalog loader.
- Headless Godot validation workflow and rule regression script added; CI result pending.

## M1 — Baseball rules (foundation started)
- Initial isolated rules engine implemented for balls, strikes, fouls, walks, hit by pitch, basic hits, home runs, outs, inning transitions, extra innings and walk-off endings.
- Expand force plays, tag-ups, sacrifice flies, double plays, dropped third strike, interference and other edge cases.
- Initial regression tests added; integrate the rules engine into animated match gameplay and expand runner/inning tests.
- Separate rule engine from scene presentation.

## M2 — Full controls
- Pitch types, aim and power.
- Swing timing and contact direction.
- Defensive player selection, fielding, throws and base-runner controls.

## M3 — Cuban competitions
- Team and roster data model.
- Serie Nacional schedule, standings and playoff bracket.
- Cuba national-team exhibition/tournament mode.
- Editable data packs with source and licensing notes.

## M4 — Realistic presentation
- Original/licensed player models, uniforms and animations.
- Stadium environments, crowd, lighting, sound and Spanish commentary.
- Camera presets and graphics settings.

## M5 — Android release
- Android export preset and reproducible GitHub Actions build.
- Signed release APK/AAB after signing credentials are configured securely.
- Performance profiling and device testing, including low-memory Android phones.

## Verification gates
Each milestone must pass project import/startup, gameplay tests for rules affected, and a release build check before being marked complete.
