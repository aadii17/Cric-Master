# Cric Master

<img src="art/logo.svg" alt="Cric Master logo" width="420">

A 3D anime-style cricket game that runs in the browser. Open `cric-master.html` with a double-click: no install, no internet needed.

## Play

Press Enter, or click anywhere, on the title screen to reach the street menu. Play, Train and Compete are shortcuts.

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

## Rive edition

The same game also runs in [Rive](https://rive.app), in the `rive` folder: same rules, grounds, characters, menus, controls and sound.

1. Install the Rive command line tool once: <https://rive.app/docs/cli/getting-started>
2. Double-click `rive/play.cmd`. The first start takes about ten seconds.

The web edition is the source of both. After changing it, run `node rive/tools/all.mjs` to bring the Rive edition up to date; add `--ui` if menus or the scoreboard changed.

## Work on it

```
npm install
npm run build          # writes cric-master.html
npm test               # rules, scorecards and lessons
node test/play/title.mjs              # the title screen in Chrome
node test/play/match.mjs bat 9411     # a full match in Chrome (also: bowl, duo)
node test/play/lessons.mjs            # all lessons in Chrome
```

- `src/sim.js`: the rules, ball physics, fielding and computer players. No drawing code, so it runs in tests.
- `src/main.js`: controls, cameras, replays and menus. `src/hud.js`: scoreboard, radar and bowling dials.
- `src/avatar.js`: players, kit and strokes. `src/cel.js`, `src/forms.js`: their two-tone paint, ink outline and sculpted shapes. `src/clubs.js`: the four clubs and their crests.
- `src/world.js`, `src/field.js`, `src/stand.js`: the grounds, stands and crowd. `src/place.js`: the town around them. `src/sky.js`, `src/trees.js`, `src/foliage.js`: clouds, trees, grass and flowers.
- `src/front.js`: the title screen, a live 3D scene. `src/lane.js`, `src/street.js`: the street scene behind the menu.
- `src/ready.js`: prepares the ground in small steps behind the menu so nothing freezes.
- `src/light.js`: sun, shade and bounce light. `src/fx.js`, `src/paint.js`: effects, lens blur and the painted finish.
- `src/comic.css`: the look of the scoreboard, menus and buttons.
- `art/logo.svg`: the logo, a plain vector file used on every screen. `art/batter.svg`, `art/title-sky.webp`: paint for the title screen. `art/forms.mjs`, `art/hair.mjs`, `art/sdf.mjs`: the players' clothes, bags and hair, sculpted in code; the build packs them into `src/forms.bin` when they change.

The logo, the title screen's batter, its leaves and its sky were traced from the project owner's own title picture. All other art and sound is made in code, and the team and player names are invented. Built with Three.js. The earlier football version is kept under the `football` tag.
