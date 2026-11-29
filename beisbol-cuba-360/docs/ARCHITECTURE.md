# Architecture

## Runtime
Godot 4.x, GDScript, 3D scene tree. Mobile renderer: Compatibility.

## Modules planned
- GameFlow: inning, half-inning, game state and transitions.
- MatchRules: balls, strikes, outs, foul balls, hits, runs and extra innings.
- Pitching: pitch selection, aim, velocity and stamina.
- Batting: timing, swing type, contact quality and ball trajectory.
- Fielding: player selection, movement, catch and throw decisions.
- Roster: teams, players, positions, handedness and ratings.
- Season: schedule, standings, playoffs and tournament progression.
- SaveData: local settings, rosters and career progress.
- Presentation: stadium, animation, camera, HUD, audio and accessibility.

## Data flow
Touch input -> gameplay controller -> match rules and action simulation -> match state -> HUD/camera/audio feedback. Season mode loads roster and schedule data, then starts a match using the selected teams.

## Performance strategy
Use Compatibility renderer, low-poly LODs, baked or inexpensive lighting where practical, pooled ball/particle objects, limited real-time shadows, and quality presets. High-quality assets will be added only after measuring on target Android devices.
