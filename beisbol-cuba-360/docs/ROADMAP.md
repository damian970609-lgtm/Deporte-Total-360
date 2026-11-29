# Roadmap

## M0 — Playable prototype (in progress)
- 3D field, provisional players and ball.
- Touch launch/swing loop.
- Basic score/count HUD.
- Validate project syntax and startup in Godot 4.4.

## M1 — Baseball rules
- Correct force plays, foul balls, walks, strikeouts, hits, outs and scoring.
- Base-running and inning transition tests.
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
