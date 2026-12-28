# Harbour Kicks

A small street football game. Double-click `harbour-kicks.html` to play. No internet or install needed.

## Controls

| With the ball | Without it | Solo | Player 1 (Gulls) | Player 2 (Lanterns) | Gamepad |
|---|---|---|---|---|---|
| Move | Move | Arrows | W A S D | Arrows | Left stick or D-pad |
| Pass | Press (hold) | S | F | J | A |
| Shoot (hold) | Poke | D | G | K | B |
| Through ball | Slide tackle | W | Y | U | RT |
| Lob | Switch player | A | T | I | Y |
| Dash (tap) | Dash | Space | H | L | X |
| Send a run | Switch player | Q | Q | O | Left stick click |

- **Shooting:** hold shoot and a star appears in the goal. Up and down move it between the posts. Let go while the bar is gold. Flick up or down as you let go to curl the ball. Red is wild.
- **Volley:** when a lob is dropping, tap shoot for a volley or overhead kick.
- **Change any key:** press K in a menu, pick a control and press the new key. C swaps between arrows and WASD during a match. With WASD, the arrow keys do the actions.
- **Everywhere:** N day/night, V camera, M sound, Esc pause. F changes the team size in a menu.
- **Training:** R skips a lesson, T restarts it, 1 to 9 jump to one, Enter opens free practice.
- **Mouse or touch:** drag on the left half to move. Press on the right half and the actions fan out around the pointer: slide onto one, or press it directly. Hold Shot and drag up or down to steer the star. Swap sides or resize in Controls.

`harbour-kicks-v1.html` is the earlier, simpler look. Its source is in `v1-src`.

## Changing the game

- `src/sim.js`: rules, physics and computer players. Difficulty is the `LEVELS` table at the top.
- `src/lessons.js`: training lessons
- `src/avatar.js`: players, kits and animations
- `src/world.js`: green, town, sea and lighting
- `src/foliage.js`: trees, bushes and grass
- `src/paint.js`: painted look and automatic quality
- `src/main.js`, `src/style.css`: controls, cameras and menus
- `src/audio.js`: sound

After a change, run `npm install` once, then `npm run build`. `npm test` simulates 216 matches and checks every lesson.
