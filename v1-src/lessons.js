import { Sim } from './sim.js';
const place = (s, team, slot, x, z, mode) => { const p = s.players.find(q => q.team === team && !q.gk && q.slot === slot); Object.assign(p, { x, z, vx: 0, vz: 0, mode: mode ?? p.mode }); return p; };
const base = (a, b, k = [false, false], level = 0) => { const s = new Sim({ sizes: [a, b], keepers: k, humans: [true, false], duration: 0, level }); s.state = 'play'; return s; };
const hold = (s, p) => { s.ball.last = null; s.ball.x = p.x; s.ball.z = p.z; s.ball.to = null; s.give(p); s.ctrl[0] = p.team === 0 ? p : s.ctrl[0]; s.events = []; };

// Each lesson: act = which action the prompt shows; done(sim, events) returns true when complete.
export const LESSONS = [
  { act: 'move', title: 'Find your feet', tip: 'Run the ball into the glowing ring.', ring: [3, 3], setup() { const s = base(1, 0); hold(s, place(s, 0, 0, -6, 0)); return s; }, done: s => Math.hypot(s.ctrl[0].x - 3, s.ctrl[0].z - 3) < 1.4 },
  { act: 'pass', title: 'Give and go', tip: 'Tap to roll it to the mate who is calling.', setup() { const s = base(2, 0); place(s, 0, 1, 3, -4, 'idle'); hold(s, place(s, 0, 0, -5, 2)); return s; }, done: (s, e) => e.some(x => x.type === 'passDone' && x.kind === 'pass') },
  { act: 'through', title: 'Pass into the gap', tip: 'Play it in front of your mate and they will chase it.', setup() { const s = base(2, 1); place(s, 0, 1, 0, -5); place(s, 1, 0, 3, 2, 'idle'); hold(s, place(s, 0, 0, -6, 1)); return s; }, done: (s, e) => e.some(x => x.type === 'passDone' && x.kind === 'through') },
  { act: 'shoot', title: 'Hit the sweet spot', tip: 'Hold to load the shot and let go in the gold. Steer to pick a corner.', setup() { const s = base(1, 0); hold(s, place(s, 0, 0, 8, 1)); return s; }, done: (s, e) => e.some(x => x.type === 'goal' && x.team === 0) },
  { act: 'lob', title: 'Up and over', tip: 'Float it over the defender in the way.', setup() { const s = base(2, 1); place(s, 0, 1, 6, 0, 'idle'); place(s, 1, 0, -0.5, 0, 'idle'); hold(s, place(s, 0, 0, -6, 0)); return s; }, done: (s, e) => e.some(x => x.type === 'passDone' && x.kind === 'lob') },
  { act: 'swap', title: 'Change defender', tip: 'Take over a different team-mate.', setup() { const s = base(2, 1); place(s, 0, 0, -8, -4); place(s, 0, 1, -3, 4); hold(s, place(s, 1, 0, 4, 0, 'idle')); return s; }, done: (s, e) => e.some(x => x.type === 'switch') },
  { act: 'slide', title: 'Clean sweep', tip: 'Get close, then slide to knock the ball away.', setup() { const s = base(1, 1); place(s, 0, 0, -3, 1); hold(s, place(s, 1, 0, 2, 0, 'idle')); return s; }, done: (s, e) => e.some(x => x.type === 'steal' && x.by.team === 0 && x.how === 'slide') },
  { act: 'passUp', title: 'Pick your target', tip: 'Hold up while you pass to find the mate on the far side.', setup() { const s = base(3, 0); place(s, 0, 0, -4, 1); place(s, 0, 1, 2, -8, 'idle'); place(s, 0, 2, 2, 8, 'idle'); hold(s, s.players.find(p => p.slot === 0)); return s; }, done: (s, e) => e.some(x => x.type === 'passDone' && x.to.slot === 1) },
  { act: 'volley', title: 'The overhead', tip: 'Lob to your mate, then tap shoot as the ball drops.', setup() { const s = base(2, 0); place(s, 0, 1, 11, -1, 'idle').face = Math.PI; hold(s, place(s, 0, 0, 5, 8)); return s; }, done: (s, e) => e.some(x => x.type === 'shot' && x.style !== 'kick') },
];
