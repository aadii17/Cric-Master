import { Sim, L, W, blankInput } from '../src/sim.js'; import { LESSONS } from '../src/lessons.js'; import assert from 'node:assert';
const dt = 1 / 60;
const only = process.argv[2];
for (const size of only ? (only === 'lessons' ? [] : [+only]) : [2, 3, 4]) for (const level of [0, 1, 2]) {
  let goals = 0, shots = 0, passes = 0, steals = 0, golden = 0, len = 0, saves = 0, bic = 0; const N = 24;
  for (let n = 0; n < N; n++) {
    const s = new Sim({ size, level, humans: [false, false], seed: n * 77 + size * 9 + level }); let still = 0, f = 0;
    while (s.state !== 'over' && f++ < 60 * 400) {
      s.step(dt); if (s.state === 'goal' && s.stateT > 2) s.resume();
      for (const e of s.events) { if (e.type === 'save') saves++; if (e.style === 'bicycle' && e.type === 'shot') bic++; } s.events.length = 0;
      for (const p of s.players) assert(Number.isFinite(p.x + p.z + p.face) && Math.abs(p.x) <= L && Math.abs(p.z) <= W, 'player out of bounds');
      assert(Number.isFinite(s.ball.x + s.ball.y + s.ball.z), 'ball NaN');
      still = s.ball.owner || s.state !== 'play' ? 0 : still + dt; assert(still < 9, `ball stuck ${JSON.stringify([s.ball.x, s.ball.z, s.ball.kind])}`);
    }
    assert(s.state === 'over', 'match did not end'); goals += s.score[0] + s.score[1]; golden += s.golden; len += f / 60;
    for (const t of s.stats) { shots += t.shots; passes += t.passes; steals += t.steals; }
  }
  const r = x => (x / N).toFixed(1); console.log(`size ${size} level ${level}: goals ${r(goals)} shots ${r(shots)} saves ${r(saves)} passes ${r(passes)} steals ${r(steals)} overheads ${r(bic)} golden ${golden}/${N} secs ${r(len)}`);
}
// Every lesson must be beatable with real button presses.
const bots = [
  (s, t) => (s.stage ? { dash: t * 10 % 2 < 1 } : { mx: 3 - s.ctrl[0].x, mz: 3 - s.ctrl[0].z }), (s, t) => ({ pass: t > .3 && t < .4 }), (s, t) => ({ through: t > .3 && t < .4 }), (s, t) => ({ shoot: t > .3 && t < 1.05, mz: 1 }),
  (s, t) => ({ lob: t > .3 && t < .4 }), (s, t) => ({ swap: t > .3 && t < .4 }),
  s => { const b = s.ball, p = s.ctrl[0], d = Math.hypot(b.x - p.x, b.z - p.z); return d > 2.5 ? { mx: b.x - p.x, mz: b.z - p.z } : { through: true }; },
  (s, t) => ({ mz: -1, pass: t > .3 && t < .4 }), (s, t) => ({ lob: t > .3 && t < .4, shoot: !s.ball.owner && s.ball.vy < -3 }),
];
if (!only || only === 'lessons') LESSONS.forEach((l, i) => { const s = l.setup(); let ok = false; for (let f = 0; f < 600 && !ok; f++) { s.events.length = 0; s.step(dt, [{ ...blankInput(), ...bots[i](s, f * dt) }]); ok = !!l.done(s, s.events); } assert(ok, `lesson ${i + 1} not completable`); });
if (!only || only === 'lessons') console.log('9 lessons completable');
// Shooting: the star must show where the ball goes, gold must be accurate, red wild, and a flick must bend the ball home.
if (!only || only === 'lessons') {
  const at = (hold, mz, seed) => { const s = LESSONS[3].setup(); s.seed = seed; let star = null, side = 0, line = 0; for (let f = 0; f < 240; f++) { const t = f * dt; s.events.length = 0; const q = s.preview(0); if (q) star = q; s.step(dt, [{ ...blankInput(), shoot: t > .2 && t < .2 + hold, mz: mz(t, .2 + hold) }]); const b = s.ball; if (s.events.some(e => e.type === 'shot')) line = [b.x, b.z]; if (line && b.x < L - .3) side = Math.max(side, Math.abs(b.z - (line[1] + (star.tz - line[1]) * (b.x - line[0]) / (L - line[0])))); if (line && b.x > L - .3) return { miss: Math.abs(b.z - star.tz), side, tz: star.tz, goal: s.score[0] }; if (s.state === 'goal') break; } return { miss: 9, side, tz: star.tz }; };
  const many = (h, mz) => Array.from({ length: 30 }, (_, i) => at(h, mz, i * 31 + 5)), avg = a => a.reduce((x, y) => x + y, 0) / a.length;
  const gold = many(.74, () => 0), red = many(.92, () => 0), up = many(.74, (t) => (t < .7 ? -1 : 0)), down = many(.74, (t) => (t < .7 ? 1 : 0)), bent = many(.74, (t, e) => (t > e - .06 ? 1 : 0));
  assert(avg(gold.map(r => r.miss)) < .3, 'gold is not accurate'); assert(avg(red.map(r => r.miss)) > avg(gold.map(r => r.miss)) * 1.8, 'red is not wilder'); assert(up[0].tz < -1.8 && down[0].tz > 1.8, 'up/down do not reach the posts'); assert(avg(bent.map(r => r.side)) > avg(gold.map(r => r.side)) + .15 && avg(bent.map(r => r.miss)) < .5, 'flick does not curl: ' + avg(bent.map(r => r.side)) + ' ' + avg(bent.map(r => r.miss)));
  const s = LESSONS[0].setup(), x0 = s.ctrl[0].x, d = new Array(2).fill(0); for (const tap of [0, 1]) { const q = LESSONS[0].setup(); for (let f = 0; f < 30; f++) q.step(dt, [{ ...blankInput(), mx: 1, dash: tap && f === 3 }]); d[tap] = q.ctrl[0].x - x0; } assert(d[1] > d[0] + .8, 'tap does not burst'); console.log('aiming, power band, curl and dash behave');
}
