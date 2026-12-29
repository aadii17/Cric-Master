# Cric Master

A 3D anime-style cricket game that runs in the browser. Open `cric-master.html` with a double-click: no install, no internet needed.

## Play

- **Quick match:** you against the computer, 2, 5 or 10 overs, bat or bowl first, three difficulties.
- **Two players:** one keyboard, or add a gamepad.
- **Training:** nine short lessons for batting, running and bowling.
- **Nets:** bat or bowl for as long as you like.

Before a match, choose from four clubs (Gulls, Lanterns, Kites, Herons), who opens the batting, and one of three grounds (Harbour Green, Blossom Park, Copper Hill). There is no online play: the game is one offline file with no server.

| | Batting | Bowling | Keyboard | Gamepad |
|---|---|---|---|---|
| Main | Attack | Standard | S | A |
| Power | Loft | Effort | D | B |
| Skill | Place | Bounce | A | X |
| Soft | Defend | Flight | W | Y |
| Run | Run | | Space | RT |
| Back | Send the runner back | Change the field | Q | LT |
| Move | Aim the shot | Move the marker, then aftertouch | Arrows | Left stick |

**To bat:** aim, then press a shot as the ring closes on the ball. **To bowl:** move the marker, hold a delivery button to run in, steer for swing or spin, and let go in the green.

**Mouse and touch:** drag on the left to aim, then press a shot button on the right. To bowl, hold the button and release in the green; slide while holding to bend the ball. Every key can be changed under Controls.

**Graphics:** Auto, Low, Medium, High or Ultra. Auto lowers the detail when frames run slow. Ultra is meant for a desktop graphics card.

Other keys: `G` graphics detail and `K` controls (menus), `V` camera (batting and bowling each remember their own), `N` day or night, `M` sound, `C` arrows or WASD, `Esc` pause.

## Work on it

```
npm install
npm run build          # writes cric-master.html
npm test               # rules, scorecards and lessons
node test/play/match.mjs bat 9411     # a full match in Chrome (also: bowl, duo)
node test/play/lessons.mjs            # all lessons in Chrome
```

- `src/sim.js`: the rules, ball physics, fielding and computer players. No drawing code, so it runs in tests.
- `src/main.js`: controls, cameras, replays and menus. `src/hud.js`: scoreboard, radar and bowling dials.
- `src/avatar.js`: players, kit and strokes. `src/clubs.js`: the four clubs and their crests.
- `src/world.js`: the grounds, stands and crowd. `src/place.js`: the town around them. `src/foliage.js`: trees, grass and flowers.
- `src/lane.js`: the street scene behind the menu.
- `src/ready.js`: prepares the ground in small steps behind the menu so nothing freezes.
- `src/light.js`: sun, shade and bounce light. `src/fx.js`, `src/paint.js`: effects, lens blur and the painted finish.
- `src/comic.css`: the look of the scoreboard, menus and buttons.

All art, sound, team names and player names are original. Built with Three.js. The earlier football version is kept under the `football` tag.
