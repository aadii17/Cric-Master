import { Sim } from './sim.js';
const bat = d => new Sim({ level: 0, humans: [true, false], net: 'bat', first: 0, drill: { easy: true, safe: true, kind: 'standard', curl: 0, mark: { x: 4.4, z: -0.22 }, ...d } });
const bowl = d => new Sim({ level: 0, humans: [true, false], net: 'bowl', first: 1, drill: { safe: true, ...d } });
const hit = (ev, f) => ev.some(e => e.type === 'hit' && f(e));
// Each lesson runs in the nets, so a new ball comes until done(sim, events) is true. act = the control shown in the prompt.
export const LESSONS = [
  { act: 'a', title: 'Middle it', tip: 'Press as the ring closes on the ball.', setup: () => bat({}), done: (s, e) => hit(e, h => h.q > 0.3) },
  { act: 'offA', title: 'Find the gap', tip: 'Aim right, then place it past the fielders.', setup: () => bat({ mark: { x: 4, z: -0.5 } }), done: (s, e) => hit(e, h => h.kind === 'place' && s.hit.ang < -0.5) },
  { act: 'y', title: 'Keep it out', tip: 'This one is at the stumps. Block it.', setup: () => bat({ mark: { x: 5.4, z: -0.02 } }), done: (s, e) => hit(e, h => h.kind === 'defend') },
  { act: 'b', title: 'Over the top', tip: 'Loft it. Good timing sends it miles.', setup: () => bat({ mark: { x: 5.2, z: -0.15 } }), done: (s, e) => hit(e, h => h.kind === 'loft' && h.q > 0.45) },
  { act: 'aRun', title: 'Call the run', tip: 'Hit the ball, then call your partner through.', setup: () => bat({ field: 2 }), done: (s, e) => e.some(x => x.type === 'ran') },
  { act: 'moveA', title: 'Pick your spot', tip: 'Move the marker into the ring, then bowl.', ring: [6.4, -0.1], setup: () => bowl({}), done: (s, e) => e.some(x => x.type === 'release') && Math.hypot(s.mark.x - 6.4, (s.mark.z + 0.1) * 2) < 0.95 },
  { act: 'holdA', title: 'Let go in the green', tip: 'Hold to run in. Release when the needle is green.', setup: () => bowl({}), done: (s, e) => e.some(x => x.type === 'release' && x.grade === 'perfect') },
  { act: 'curl', title: 'Bend it', tip: 'Hold to run in and steer left or right as you go.', setup: () => bowl({}), done: (s, e) => e.some(x => x.type === 'release') && Math.abs(s.curl) > 0.6 },
  { act: 'holdA', title: 'Knock them over', tip: 'The batter will leave it. Hit the stumps.', setup: () => bowl({ safe: false, leave: true, easy: true, mark: { x: 5.6, z: -0.14 } }), done: (s, e) => e.some(x => x.type === 'stumps') },
];
