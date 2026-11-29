# Roadmap

## M0 — Playable prototype (in progress; menu, data and adaptive memory added)
- 3D field, provisional players and ball.
- Touch launch/swing loop.
- Basic score/count HUD.
- Team selection menu and team catalog loader.
- Visual reference catalog linking stadium photo pages, current-season team profiles and uniform/player sources for all 16 clubs.
- Individual open-license stadium photo register and asset-licensing documentation.
- Android v2 plugin prototype exposing RAM statistics; Auto/Low/Balanced/High/Ultra profiles; runtime render scale and FPS adaptation.
- Headless Godot workflow now builds the Android memory AAR, imports the project, runs baseball-rule tests and RAM-profile tests; CI result pending.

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

## M4 — Realistic presentation (reference and asset pipeline documented)
- Original/licensed player models, uniforms and animations.\n- Create all 16 home parks with team-specific dimensions and visual details; load only the selected park per match.\n- Use crowd instancing, LOD and asset variants for low/balanced/high profiles.
- Stadium environments, crowd, lighting, sound and Spanish commentary.
- Camera presets and graphics settings.

## M5 — Android release
- Android export preset and reproducible GitHub Actions build.
- Signed release APK/AAB after signing credentials are configured securely.
- Performance profiling and device testing, including low-memory Android phones.\n- Validate memory-class behavior, low-memory callbacks, sustained FPS, heat and scene changes on at least three device tiers.

## Verification gates
Each milestone must pass project import/startup, gameplay tests for rules affected, and a release build check before being marked complete.
