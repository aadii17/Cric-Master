// Cricket engine. No rendering or DOM here, so it can run in Node for tests.
// The pitch runs along x: the striker's stumps are at +END, the bowler's at -END. Off side is -z, leg side is +z (right-handers).
export const END = 10.06, CREASE = 8.84, R = 52, G = 9.8, HITX = 8.35, STUMP_H = 0.72;
export const TS = 0.6;          // the ball travels at this fraction of real time, so there is time to react
export const LEAD = 0.2;        // ideal press is this many seconds before the ball arrives
export const GREEN = [0.8, 0.92], GREEN_FAST = [0.84, 0.91], OKAY = 0.62, RUNUP = 1.45;
export const LEVELS = [
  { name: 'Sunday Stroll', note: 'Friendly bowling and generous timing.', win: 1.35, bowl: 0.42, bat: 0.125, brave: 0.5, field: 0.86 },
  { name: 'Dockside Derby', note: 'They swing it, spin it and find the gaps.', win: 1, bowl: 0.26, bat: 0.098, brave: 0.62, field: 0.95 },
  { name: 'Harbour Legends', note: 'Quick, accurate and hard to get out.', win: 0.82, bowl: 0.15, bat: 0.078, brave: 0.7, field: 1.03 },
];
export const TEAMS = [
  { name: 'Gulls', short: 'GUL', players: ['Ned Marsh', 'Ola Finch', 'Sam Quay', 'Ravi Shore', 'Tess Reef', 'Kit Harrow', 'Joss Wick', 'Mina Cole', 'Abe Tarn', 'Pip Lowe', 'Cal Byrne'] },
  { name: 'Lanterns', short: 'LAN', players: ['Ivo Lark', 'Dee Ember', 'Max Flint', 'Uma Glow', 'Rex Taper', 'Noor Wells', 'Hal Brand', 'Zoe Cinder', 'Art Kindle', 'Bea Spark', 'Lou Ashby'] },
];
// Buttons: a, b, x, y. Batting: attack, loft, place, defend. Bowling: standard, effort, bounce, flight.
export const SHOTS = { a: 'attack', b: 'loft', x: 'place', y: 'defend' }, BALLS = { a: 'standard', b: 'effort', x: 'bounce', y: 'flight' };
const SHOT = { defend: { win: 0.3, v: [3, 3], el: [-6, 5] }, place: { win: 0.21, v: [8, 14], el: [0, 12] }, attack: { win: 0.175, v: [13, 19], el: [1, 24] }, loft: { win: 0.155, v: [15, 17.5], el: [35, 26] } };
const BALL = { pace: { standard: [33, 0.62], effort: [37, 0.64], bounce: [32, 0.82], flight: [26, 0.66] }, spin: { standard: [22, 0.68], effort: [25.5, 0.62], bounce: [21.5, 0.86], flight: [18.5, 0.74] } };
const FIELDS = [
  { name: 'Balanced', at: [[16.8, -2.3], [9, -29], [-9, -29], [-28, -14], [-28, 15], [-5, 31], [13, 30], [36, 25], [35, -25]] },
  { name: 'Attacking', at: [[16.8, -2.3], [16.2, -4.4], [10, -21], [-6, -22], [-19, -9], [-19, 10], [-2, 22], [11, 21], [37, 22]] },
  { name: 'Defensive', at: [[12, -44], [-6, -27], [-24, -40], [-43, -16], [-43, 17], [-21, 42], [11, 45], [-4, 25], [38, -24]] },
];
export { FIELDS };
const clamp = (v, a, b) => Math.max(a, Math.min(b, v)), hyp = Math.hypot, wrap = a => Math.atan2(Math.sin(a), Math.cos(a)), D2R = Math.PI / 180;
export const blankInput = () => ({ mx: 0, mz: 0, a: false, b: false, x: false, y: false, run: false, back: false });
const RUN_TIME = 2.45, FROM = -8.6, TO = 8.6;

export class Sim {
  constructor(o = {}) {
    this.level = LEVELS[o.level ?? 1]; this.humans = o.humans ?? [true, false]; this.overs = o.overs ?? 2; this.net = o.net ?? null; // net: 'bat' or 'bowl' for endless practice
    this.seed = o.seed ?? (Math.random() * 1e9) | 0; this.events = []; this.t = 0; this.prev = [blankInput(), blankInput()]; this.drill = o.drill ?? {}; this.field = this.drill.field ?? 0;
    this.inns = []; this.innings(o.first ?? 0);
  }
  rnd() { let t = (this.seed = (this.seed + 0x6d2b79f5) | 0); t = Math.imul(t ^ (t >>> 15), 1 | t); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; }
  gauss() { return (this.rnd() + this.rnd() + this.rnd() - 1.5) * 1.15; }
  emit(type, d = {}) { this.events.push({ type, ...d }); }
  get inn() { return this.inns[this.inns.length - 1]; }
  get bat() { return this.inn.team; }
  get bowl() { return 1 - this.inn.team; }
  get striker() { return this.inn.cards[this.inn.s]; }
  get bowlerCard() { return this.inn.bowlers[this.inn.b]; }
  get target() { return this.inns.length > 1 ? this.inns[0].runs + 1 : 0; }
  // Which way the screen faces: 1 = from behind the striker, -1 = from behind the bowler.
  get view() { return this.humans[this.bat] ? 1 : this.humans[this.bowl] ? -1 : 1; }
  world(i) { return this.view > 0 ? { x: i.mz, z: -i.mx } : { x: -i.mz, z: i.mx }; }

  innings(team) {
    const pl = TEAMS[team].players, bl = TEAMS[1 - team].players;
    this.inns.push({ team, runs: 0, wkts: 0, balls: 0, extras: 0, log: [], cards: pl.map(name => ({ name, r: 0, b: 0, f: 0, x: 0, out: '' })), s: 0, ns: 1, next: 2, b: 0, bowlers: [6, 7, 8, 9, 10].map((k, i) => ({ name: bl[k], kind: ['pace', 'pace', 'spin', 'pace', 'spin'][i], balls: 0, runs: 0, w: 0 })) });
    this.fielders = Array.from({ length: 11 }, (_, i) => ({ i, x: 0, z: 0, vx: 0, vz: 0, face: 0, act: '', actT: 0, dur: 1, side: 1 })); this.batters = [0, 1].map(i => ({ i, x: 0, z: 0, vx: 0, vz: 0, face: 0, act: '', actT: 0, dur: 1, side: 1, shot: null })); this.ump = { x: -12.6, z: 0.15, vx: 0, vz: 0, face: 0, act: '', actT: 0, dur: 1, side: 1 };
    this.setField(this.field); this.nextBall(true);
  }
  setField(k) { this.field = (k + FIELDS.length) % FIELDS.length; }
  home(f) { // 0 = bowler, 1 = keeper, 2.. = fielders
    const spin = this.bowlerCard.kind === 'spin'; if (f.i === 0) return spin ? [-15.5, -1.4] : [-25, -2.2]; if (f.i === 1) return spin ? [11.9, -0.25] : [19.5, -0.75]; return FIELDS[this.field].at[f.i - 2];
  }
  act(p, act, dur) { p.act = act; p.actT = 0; p.dur = dur; }
  nextBall(fresh) {
    this.state = 'ready'; this.st = 0; this.ball = { x: -20, y: 1, z: 0, vx: 0, vy: 0, vz: 0, held: 0, on: false }; this.mark = { x: 4.4, z: -0.12 }; this.curl = 0; this.meter = 0; this.key = null; this.rel = null; this.shot = null; this.plan = null; this.run = { on: false, p: 0, v: 1, n: 0, q: 0 }; this.hit = null; this.dead = 0; this.result = null; this.noball = false; this.aim = null; this.pressed = null; this.ai = null; this.thrown = null; this.swapEnds = false;
    if (this.drill.mark) Object.assign(this.mark, this.drill.mark);
    const [s, n] = this.batters; Object.assign(s, { x: 8.72, z: 0.42, vx: 0, vz: 0, face: -Math.PI / 2, act: 'stance', actT: 0, dur: 99, shot: null }); Object.assign(n, { x: -8.75, z: 2.1, vx: 0, vz: 0, face: 0, act: '', shot: null });
    if (fresh) for (const f of this.fielders) { [f.x, f.z] = this.home(f); f.vx = f.vz = 0; }
    Object.assign(this.ump, { x: -12.6, z: 0.15, face: 0, act: '' }); this.emit('ready');
  }

  // ---------- delivery ----------
  startRun(kind) { this.state = 'runup'; this.st = 0; this.kind = kind; this.meter = 0; this.rel = null; this.curl = 0; this.noball = false; this.emit('runup', { kind }); }
  green() { return this.kind === 'effort' ? GREEN_FAST : GREEN; }
  grade(m) { const g = this.green(); return m >= 1 ? 'over' : m >= g[0] && m <= g[1] ? 'perfect' : m > g[1] ? 'late' : m >= OKAY ? 'good' : 'early'; }
  release() {
    const spin = this.bowlerCard.kind === 'spin', [v0, e] = BALL[this.bowlerCard.kind][this.kind], g = this.grade(this.rel), calm = this.drill.easy ? 0.3 : 1, err = { perfect: 0.07, good: 0.28, early: 0.62, late: 0.48, over: 0.4 }[g] * calm, b = this.ball;
    this.noball = g === 'over'; const v = v0 * (g === 'early' ? 0.88 : g === 'good' ? 0.96 : 1) * (1 + this.gauss() * 0.02), x0 = FROM, y0 = 2.06, z0 = -0.5;
    const px = clamp(this.mark.x + this.gauss() * err * 2.6, -4, 8.8), pz = this.mark.z + this.gauss() * err, T = (px - x0) / v, bend = spin ? this.curl * 0.8 : this.curl * 3.1;
    Object.assign(b, { x: x0, y: y0, z: z0, vx: v, vy: (0.04 - y0 + 0.5 * G * T * T) / T, vz: (pz - z0) / T - bend * T / 2, on: true, bend, held: null, spin }); this.pitchAt = { x: px, z: pz }; this.bounced = false; this.e = e; this.deviate = spin ? this.curl * 2.5 + this.gauss() * 0.15 : this.curl * 0.35 + this.gauss() * 0.22 * calm;
    this.tc = px < HITX ? T + (HITX - px) / (v * 0.86) : (HITX - x0) / v; this.bt = 0; this.kmh = v * 3.6; this.state = 'ball'; this.st = 0; this.bowlGrade = g; this.emit('release', { grade: g, kmh: this.kmh, noball: this.noball }); if (!this.humans[this.bat]) this.aiBat();
  }
  flight(dt) { // before the bat: exact flight, then the bounce
    const b = this.ball; b.vy -= G * dt; b.vz += (this.bounced ? 0 : b.bend) * dt; b.x += b.vx * dt; b.y += b.vy * dt; b.z += b.vz * dt;
    if (!this.bounced && b.x >= this.pitchAt.x && b.y < 0.35) { this.bounced = true; b.y = 0.04; b.vy = Math.abs(b.vy) * this.e; b.vx *= 0.86; b.vz += this.deviate; this.emit('bounce', { x: b.x, z: b.z, v: 4 }); } else if (b.y < 0.04 && b.vy < 0) { b.y = 0.04; b.vy *= -0.5; }
  }
  // ---------- batting ----------
  swing(type, aim) { if (this.shot) return; this.shot = { type, aim, e: (this.tc - this.bt) / TS - LEAD }; const s = this.batters[0]; this.act(s, 'shot', 0.95); s.shot = { type, ang: aim ?? 0, y: this.contactY(), early: this.shot.e }; this.emit('swing', { kind: type }); }
  contactY() { const b = this.ball, p = this.pitchAt; if (this.bounced) { const t = (HITX - b.x) / b.vx; return Math.max(0.04, b.y + b.vy * t - 4.9 * t * t); } if (p.x >= HITX) return 0.15; const T = (p.x - FROM) / b.vx, vb = Math.abs(b.vy - G * Math.max(0, (p.x - b.x) / b.vx)) * this.e, t = (HITX - p.x) / (b.vx * 0.86); return T && Math.max(0.04, vb * t - 4.9 * t * t); }
  fit(ang, y, z) { const a = Math.abs(ang) / D2R; let f = 1; if (y > 1.02) f -= a < 40 ? 0.2 : 0; else if (y < 0.4) f -= a > 75 ? 0.22 : 0; if (z < -0.28) f -= ang > 0.35 ? 0.25 : 0; else if (z > 0.14) f -= ang < -0.35 ? 0.25 : 0; return f; }
  contact() {
    const b = this.ball, s = this.shot, z = b.z, y = b.y; if (!s) return this.miss(); const S = SHOT[s.type], win = S.win * (this.humans[this.bat] ? this.level.win : 1) * (this.drill.easy ? 1.3 : 1), n = Math.abs(s.e) / win;
    if (z < -1.15 || z > 0.95 || y > 2 || n > 1.3 || (n > 1 && this.rnd() < 0.45)) { this.emit('miss', { e: s.e }); return this.miss(); }
    const base = s.aim ?? clamp(-z * -0.9, -0.5, 0.5), late = Math.sign(s.e) * n; if (n > 1) {
      if (this.rnd() < 0.12 && !this.noball) { this.ballTo(14, 0.02, z); return this.out('bowled', 'Played on'); }
      this.emit('edge'); return this.launch((s.e < 0 ? -1 : 1) * (152 + this.rnd() * 24) * D2R, 11 + this.rnd() * 9, 3 + this.rnd() * 20, 0.1, 'edge');
    }
    const q = clamp(1 - n * n * 0.85, 0.1, 1) * this.fit(base, y, z), grade = n < 0.32 ? 'Perfect' : s.e > 0 ? 'Early' : 'Late', w = 1 - q; let ang = wrap(base + late * 0.62 + this.gauss() * (0.05 + w * 0.2)), v = S.v[0] + S.v[1] * q + (s.type === 'defend' ? 0 : (this.kmh - 90) * 0.03), el = S.el[0] + S.el[1] * w * (0.35 + this.rnd() * 0.9);
    if (s.type === 'loft') { el = 35 + this.gauss() * 3 + w * 30 * (this.rnd() < 0.75 ? 1 : -0.9); v *= 1 - w * 0.12; } this.emit('hit', { q, grade, kind: s.type, e: s.e, power: v / 32 }); this.launch(ang, v, el, q, grade);
  }
  // Send the ball off the bat and work out who will field it, and when.
  launch(ang, v, el, q, grade) {
    const b = this.ball, e = el * D2R; b.y = Math.max(0.12, Math.min(b.y, 1.5)); Object.assign(b, { vx: -Math.cos(ang) * v * Math.cos(e), vz: Math.sin(ang) * v * Math.cos(e), vy: v * Math.sin(e), bend: 0 }); this.hit = { ang, v, el, q, grade, t: 0 }; this.state = 'play'; this.st = 0; this.striker.b += this.noball ? 0 : 0; this.act(this.fielders[0], '', 1);
    this.pi = 0; const path = this.path = [], c = { ...b }; let bounced = -1; for (let i = 0; i < 260; i++) { path.push([c.x, c.y, c.z]); const y = c.y; this.fly(c, 0.04); if (bounced < 0 && y > 0.06 && c.y <= 0.05) bounced = i + 1; if (hyp(c.x, c.z) >= R) { path.push([c.x, c.y, c.z]); this.rope = { i: i + 1, six: bounced < 0 && c.y > 0.1 }; break; } this.rope = null; if (hyp(c.vx, c.vz) < 0.25 && c.y < 0.06) break; }
    if (bounced < 0) bounced = path.length; let best = null; const sp = 6.5 * (this.humans[this.bowl] ? 0.97 : this.level.field);
    for (const f of this.fielders) { const react = f.i < 2 ? 0.34 : 0.3 + this.rnd() * 0.1; for (let i = 1; i < path.length; i++) { const t = i * 0.04, [x, y, z] = path[i]; if (y > 2.35 || hyp(x, z) > R - 0.4) continue; const d = Math.max(0, hyp(x - f.x, z - f.z) - (f.i === 1 ? 1.35 : 1.05)), can = sp * Math.max(0, t - react); if (d <= can) { const slack = can > 0 ? d / can : 0; if (!best || t < best.t) best = { f, t, i, x, z, y, air: i <= bounced && y > 0.12, stretch: slack, blast: v / (4 + hyp(x - 8.4, z)) }; break; } if (t < react && d === 0 && i <= bounced && y > 0.25) { if (!best || t < best.t) best = { f, t, i, x, z, y, air: true, stretch: 0.8, blast: 3 }; break; } } }
    if (!best && !this.rope) { const p = path[path.length - 1]; let f = null, m = 1e9; for (const q of this.fielders) { const d = hyp(q.x - p[0], q.z - p[2]); if (d < m) { m = d; f = q; } } best = { f, t: Math.max(path.length * 0.04, m / sp + 0.4), i: path.length - 1, x: p[0], z: p[2], y: 0, air: false, stretch: 0, blast: 0 }; }
    if (this.drill.nofield) best = this.rope ? null : best; this.plan = best; if (best) { const p = best.air ? clamp(0.97 - best.stretch * best.stretch * 0.42 - Math.max(0, best.blast - 1.2) * 0.22, 0.2, 0.97) : 0; best.catch = best.air && this.rnd() < p * (this.humans[this.bowl] ? 1 : 0.85 + 0.15 * this.level.field); const near = best.x > 0 ? END : -END; best.end = near; best.back = best.t + (best.stretch > 0.93 ? 0.75 : 0.45) + hyp(best.x - near, best.z) / 26; }
  }
  fly(b, dt) {
    const v = hyp(b.vx, b.vy, b.vz); if (b.y > 0.05 || b.vy > 0.3) { const k = 0.0055 * v * dt; b.vx -= b.vx * k; b.vz -= b.vz * k; b.vy -= G * dt + b.vy * k; b.x += b.vx * dt; b.z += b.vz * dt; b.y += b.vy * dt; if (b.y <= 0.04) { b.y = 0.04; if (b.vy < -1.3) { b.vy *= -0.42; b.vx *= 0.78; b.vz *= 0.78; b.hop = -b.vy; } else b.vy = 0; } }
    else { const h = hyp(b.vx, b.vz), d = Math.max(0, h - (2.6 + h * 0.13) * dt) / (h || 1); b.vx *= d; b.vz *= d; b.x += b.vx * dt; b.z += b.vz * dt; b.y = 0.04; }
  }
  ballTo(vx, vy, z) { Object.assign(this.ball, { vx, vy, vz: (0 - z) * 0.5, bend: 0 }); }
  miss() { this.state = 'through'; this.st = 0; this.passed = false; }
  through(dt) {
    const b = this.ball, px = b.x; this.flight(dt * TS); if (!this.passed && b.x >= 8.62 && px < 8.62) { // pads
      const t = (END - b.x) / b.vx, sz = b.z + b.vz * t, sy = b.y + b.vy * t - 4.9 * t * t, hitting = Math.abs(sz) < 0.11 && sy < STUMP_H, block = b.z > 0.17 && b.z < 0.6 || (Math.abs(b.z) <= 0.17 && this.rnd() < 0.38);
      if (block && b.y < 0.62) { b.vx = -2.5; b.vz = 1.4 - this.rnd() * 3; b.vy = 1.2; this.state = 'play'; this.st = 0; this.pad = true; this.dead = 1.3; this.emit('pad'); if (hitting && this.pitchAt.z < 0.16 && b.z < 0.24 && !this.noball && !this.drill.safe) return this.out('lbw', 'LBW'); this.dot(); return; }
    }
    if (!this.passed && b.x >= END) { this.passed = true; if (Math.abs(b.z) < 0.135 && b.y < STUMP_H + 0.04 && !this.noball) { b.vx *= 0.3; b.vy = 1.5; this.emit('stumps'); return this.out('bowled', 'Bowled'); } if ((b.z < -0.98 || b.z > 0.72) && !this.shot && !this.noball) this.wide = true; }
    const k = this.fielders[1]; if (b.x >= k.x - 0.35) { b.held = 1; b.on = false; this.act(k, 'gather', 0.5); this.emit('gather'); this.state = 'play'; this.dead = 0.95; if (this.wide) { this.wide = false; this.extra('wide'); } else this.dot(); }
  }

  // ---------- scoring ----------
  extra(kind) { const n = this.inn; n.runs++; n.extras++; this.bowlerCard.runs++; n.log.push(kind === 'wide' ? 'Wd' : 'Nb'); this.result = { kind, runs: 1 }; if (kind === 'wide') { this.act(this.ump, 'wide', 1.6); this.emit('wide'); } this.counted = true; }
  legal() { const n = this.inn, c = this.bowlerCard; n.balls++; c.balls++; this.striker.b++; }
  score(r, kind = '') {
    const n = this.inn, c = this.bowlerCard, s = this.striker; if (this.noball) { n.runs++; n.extras++; c.runs++; s.b++; this.act(this.ump, 'noball', 1.6); } else this.legal(); n.runs += r; c.runs += r; s.r += r; if (kind === 'four') s.f++; if (kind === 'six') s.x++; n.log.push((this.noball ? 'Nb' : '') + (r || (this.noball ? '' : '0'))); this.result = { kind: kind || 'runs', runs: r, noball: this.noball };
    if (kind) this.act(this.ump, kind, 2.2); if (r % 2 && !kind) [n.s, n.ns] = [n.ns, n.s]; this.counted = true; this.emit('scored', { runs: r, kind, noball: this.noball });
  }
  dot() { this.score(0); }
  out(how, text, who = this.inn.s, runs = 0) {
    if (this.drill.safe || (this.net && how !== 'x' && this.net === 'bat')) { this.emit('beaten', { how, text }); this.state = 'play'; this.dead = 1.4; this.dot(); return; } const n = this.inn, c = this.bowlerCard; this.legal(); n.runs += runs; c.runs += runs; this.striker.r += runs; n.wkts++; n.log.push('W'); const card = n.cards[who]; card.out = text; if (how !== 'runout') c.w++; this.result = { kind: 'wicket', how, text, who: card.name, r: card.r, b: card.b }; this.counted = true; this.fallen = who; this.state = 'play'; this.dead = 2.6;
    for (const f of this.fielders) this.act(f, 'cheer', 3); this.act(this.ump, 'out', 2.6); this.emit('wicket', { how, text, name: card.name, r: card.r, b: card.b });
  }
  finishBall() {
    const n = this.inn, lots = this.net ? 1e9 : this.overs * 6, legal = this.result && !this.result.noball && this.result.kind !== 'wide'; if (this.fallen != null) { if (n.next < 11) { const i = n.next++; if (this.fallen === n.s) n.s = i; else n.ns = i; } this.fallen = null; }
    this.counted = false; if (this.net) { n.wkts = 0; if (n.next > 8) { n.next = 2; } if (n.balls && n.balls % 6 === 0 && legal) { n.b = (n.b + 1) % 5; n.log = []; } this.emit('dead'); return this.nextBall(); }
    if (n.wkts >= 10 || n.balls >= lots || (this.target && n.runs >= this.target)) { this.emit('dead'); if (this.inns.length > 1) { this.state = 'over'; this.st = 0; this.emit('over', { win: this.winner() }); } else { this.state = 'break'; this.st = 0; this.emit('innings'); } return; }
    if (n.balls % 6 === 0 && legal) { [n.s, n.ns] = [n.ns, n.s]; this.emit('overEnd', { over: n.balls / 6 }); n.b = (n.b + 1) % 5; n.log = []; } this.emit('dead'); this.nextBall();
  }
  second() { if (this.state === 'break') this.innings(1 - this.inn.team); }
  winner() { const [a, b] = this.inns; return a.runs === b.runs ? -1 : a.runs > b.runs ? a.team : b.team; }

  // ---------- running ----------
  callRun() { const r = this.run; if (this.state !== 'play' || !this.hit || this.counted || this.hit.v < 4 && this.hit.el < 0) return; if (r.on) { if (r.v < 0) r.v = 1; else r.q = 1; } else { r.on = true; r.p = 0; r.v = 1; this.emit('runCall'); } }
  callBack() { const r = this.run; r.q = 0; if (r.on && r.v > 0 && r.p < 0.6) { r.v = -1; this.emit('sentBack'); } }
  runs(dt) {
    const r = this.run; if (r.on) { r.p += r.v * dt / RUN_TIME; if (r.p >= 1) { r.n++; r.p = 0; r.on = false; this.swapEnds = !this.swapEnds; this.emit('ran', { n: r.n }); if (r.q) { r.q = 0; r.on = true; } } else if (r.p <= 0) { r.p = 0; r.on = false; r.v = 1; } }
    const [s, n] = this.batters, k = r.p * r.p * (3 - 2 * r.p) * 0.35 + r.p * 0.65, a = this.swapEnds ? 1 - k : k, sx = TO + (FROM - TO) * a, nx = FROM + (TO - FROM) * a, sp = r.on ? 6.4 : 0, dir = (this.swapEnds ? -1 : 1) * r.v; if (r.on || r.n) { for (const [q, x, z, d] of [[s, sx, 0.95, -dir], [n, nx, 1.95, dir]]) { q.vx = d * sp; q.x += (x - q.x) * Math.min(1, dt * 14); q.z += (z - q.z) * Math.min(1, dt * 5); q.act = ''; if (r.on) q.face = d > 0 ? 0 : Math.PI; } } else { n.x += (FROM - (n.x > FROM ? 0 : 0) - n.x) * 0; }
  }
  aiRun() { const r = this.run, p = this.plan; if (r.on || this.counted || !this.hit || (this.hit.v < 6 && this.hit.el < 0)) return; if (this.rope && !p) { if (!r.n && this.hit.t > 0.5) this.callRun(); return; } if (!p || (p.air && this.hit.t < p.t)) return; this.nerve ??= 0.02 + this.rnd() * 0.3; if (this.hit.t > 0.12 && this.hit.t + RUN_TIME < p.back + (p.air ? 1.1 : 0) - this.nerve) this.callRun(); }

  // ---------- the computer ----------
  aiBowl() {
    const L = this.level, spin = this.bowlerCard.kind === 'spin', r = this.rnd(), kind = r < 0.5 ? 'standard' : r < 0.68 ? 'flight' : r < 0.84 ? 'effort' : 'bounce', len = this.rnd(); this.mark.x = this.drill.mark?.x ?? clamp((len < 0.16 ? 7.6 : len < 0.72 ? 4.6 : len < 0.88 ? 6.2 : 1.2) + this.gauss() * 1.2 - (kind === 'bounce' && !spin ? 2.5 : 0) + (spin ? 0.9 : 0), -1, 8.7); this.mark.z = this.drill.mark?.z ?? clamp(-0.18 + this.gauss() * 0.42 * (0.6 + L.bowl), -0.95, 0.4);
    this.ai = { kind: this.drill.kind || kind, curl: this.drill.curl ?? clamp(this.gauss() * (1.35 - L.bowl), -1, 1), rel: clamp(0.86 + this.gauss() * L.bowl * 0.55, 0.45, this.rnd() < 0.985 ? 0.97 : 1.02) };
  }
  aiBat() {
    const L = this.level, n = this.inn, b = this.ball, y = this.contactY(), t = this.tc - this.bt, z = this.pitchAt.z + (this.tc * 0.4) * this.deviate * 0.35, ballsLeft = this.overs * 6 - n.balls, need = this.target ? (this.target - n.runs) / Math.max(1, ballsLeft) : 1.35 + (n.balls / (this.overs * 6)) * 0.6 - n.wkts * 0.08; if (this.drill.leave) return;
    if (z < -0.95 || z > 0.75) return (this.pressed = null); const r = this.rnd(), go = clamp(need * 0.34 * L.brave + 0.06, 0.06, 0.62), danger = Math.abs(z) < 0.2 && y < 0.7; let type = r < go * 0.55 ? 'loft' : r < go * 0.55 + 0.34 ? 'attack' : r < 0.86 ? 'place' : 'defend'; if (danger && need < 1.4 && this.rnd() < 0.25) type = 'defend';
    let best = 0, bs = -1e9; for (let k = 0; k < 12; k++) { const a = (-130 + k * 23.6) * D2R; let gap = 1; for (const f of this.fielders) if (f.i > 1) gap = Math.min(gap, Math.abs(wrap(Math.atan2(f.z, -(f.x - 8.4)) - a)) / 0.45); const s = this.fit(a, y, z) * 2.2 + gap * 0.9 + this.rnd() * 0.9; if (s > bs) { bs = s; best = a; } }
    const hard = 1 + Math.abs(this.curl) * 0.35 + (this.bowlGrade === 'perfect' ? 0.22 : this.bowlGrade === 'good' ? 0.05 : -0.2) + (this.pitchAt.x > 3 && this.pitchAt.x < 6 ? 0.12 : 0) + (this.kind !== 'standard' ? 0.1 : 0) + (this.pitchAt.x > 7.6 ? 0.2 : 0), e = this.gauss() * 1.45 * L.bat * hard + (type === 'loft' ? this.gauss() * 0.03 : 0); this.pressed = { type, aim: best, at: this.tc - (LEAD + e) * TS };
    void t; void b;
  }

  // ---------- stepping ----------
  go(p, x, z, sp, dt, stop = 0.15) { const dx = x - p.x, dz = z - p.z, d = hyp(dx, dz), v = d > stop ? Math.min(sp, d * 5) : 0, k = Math.min(1, dt * 9); p.vx += (d ? dx / d * v - p.vx : -p.vx) * k; p.vz += (d ? dz / d * v - p.vz : -p.vz) * k; p.x += p.vx * dt; p.z += p.vz * dt; if (v > 0.6) this.turn(p, Math.atan2(dz, dx), dt * 10); return d; }
  turn(p, a, k) { p.face += wrap(a - p.face) * Math.min(1, k); }
  step(dt, inputs = []) {
    this.t += dt; this.st += dt; const ib = inputs[this.bat] || blankInput(), iw = inputs[this.bowl] || blankInput(), pb = this.prev[this.bat], pw = this.prev[this.bowl], hit = (i, p, k) => i[k] && !p[k], hb = this.humans[this.bat], hw = this.humans[this.bowl];
    for (const p of [...this.fielders, ...this.batters, this.ump]) if (p.act) { p.actT += dt; if (p.actT >= p.dur) { p.act = p === this.batters[0] && !this.run.on && !this.run.n && this.state !== 'ready' ? 'held' : ''; p.actT = 0; p.dur = 99; } }
    const aimW = this.world(ib); this.aim = hyp(aimW.x, aimW.z) > 0.3 ? Math.atan2(aimW.z, -aimW.x) : null;
    if (this.state === 'ready') {
      let set = true; for (const f of this.fielders) { const [x, z] = this.home(f), d = this.go(f, x, z, this.st > 2.5 ? 11 : 6, dt); if (f.i === 0 && d > 1.2) set = false; if (Math.hypot(f.vx, f.vz) < 0.5) this.turn(f, Math.atan2(-f.z, 8 - f.x), dt * 6); }
      if (this.st > 4) set = true; this.ball.x = this.fielders[0].x; this.ball.z = this.fielders[0].z; this.ball.held = 0;
      if (hw) { const w = this.world(iw); this.mark.x = clamp(this.mark.x + w.x * 6 * dt, -1.5, 8.7); this.mark.z = clamp(this.mark.z + w.z * 1.7 * dt, -1.2, 1.1); if (hit(iw, pw, 'back')) { this.setField(this.field + 1); this.st = Math.min(this.st, 1); this.emit('field', { name: FIELDS[this.field].name }); } for (const k of 'abxy') if (hit(iw, pw, k)) this.early = k; if (this.early && !iw[this.early]) this.early = null; // pressed before the bowler is back: start as soon as they are
        if (set && this.st > 0.5 && this.early) { this.held = this.early; this.early = null; this.startRun(BALLS[this.held]); } }
      else if (set && this.st > (hb ? 1.15 : 0.6)) { this.aiBowl(); this.startRun(this.ai.kind); }
    } else if (this.state === 'runup') {
      this.meter = Math.min(1.02, this.meter + dt / RUNUP); const f = this.fielders[0], [hx, hz] = this.home(f), k = Math.min(1, this.meter / 0.86), s = (FROM - 0.35 - hx) / (RUNUP * 0.86); f.x = hx + (FROM - 0.35 - hx) * k; f.z = hz + (-0.72 - hz) * Math.min(1, k * 1.4); f.vx = s * (k < 1 ? 1 : 0.3); f.vz = 0; f.face = 0; this.ball.x = f.x; this.ball.z = f.z; if (this.meter > 0.6 && f.act !== 'bowl') this.act(f, 'bowl', 1);
      if (f.act === 'bowl') f.actT = Math.min(0.5, (this.meter - 0.6) / 0.26 * 0.5); for (const q of this.fielders) if (q.i > 1 && !q.act) this.act(q, 'ready', 9);
      if (hw) { const w = this.world(iw); if (this.rel == null) { this.curl = clamp(this.curl + w.z * 2.6 * dt, -1, 1); if (!iw[this.held] || this.meter >= 1) this.rel = this.meter; } } else { this.curl += (this.ai.curl - this.curl) * dt * 4; if (this.rel == null && this.meter >= this.ai.rel) this.rel = Math.min(1, this.ai.rel); }
      if (this.rel != null && this.meter >= 0.86) { f.actT = 0.5; this.release(); }
    } else if (this.state === 'ball') {
      const h = dt * TS, was = this.bt; this.bt += h; this.flight(h); if (hw && !this.bounced && !this.ball.spin) this.ball.bend += this.world(iw).z * 2.2 * dt;
      if (hb) { for (const k of 'abxy') if (hit(ib, pb, k)) { this.swing(SHOTS[k], this.aim); break; } } else if (this.pressed && was < this.pressed.at && this.bt >= this.pressed.at) this.swing(this.pressed.type, this.pressed.aim); else if (this.pressed && this.pressed.at <= 0 && !this.shot) this.swing(this.pressed.type, this.pressed.aim);
      if (this.bt >= this.tc) this.contact();
    } else if (this.state === 'through') this.through(dt);
    else if (this.state === 'play') this.play(dt, ib, pb, hb, hit);
    for (let i = 0; i < 2; i++) this.prev[i] = { ...(inputs[i] || blankInput()) };
  }
  play(dt, ib, pb, hb, hit) {
    const b = this.ball, h = this.hit, p = this.plan, bw = this.fielders[0]; if (this.dead > 0) { if (b.held == null && b.on) this.fly(b, dt); this.runs(dt); this.dead -= dt; if (this.dead <= 0) { this.dead = 0; if (!this.counted) this.settle(); this.finishBall(); } return; }
    h.t += dt; if (hb) { if (hit(ib, pb, 'run')) this.callRun(); if (hit(ib, pb, 'back')) this.callBack(); } else this.aiRun();
    const was = this.run.on; this.runs(dt); const T = h.t;
    if (this.thrown) { const q = this.thrown; q.t += dt; const k = Math.min(1, q.t / q.dur); b.x = q.x + (q.tx - q.x) * k; b.z = q.z + (q.tz - q.z) * k; b.y = 1.4 + (0.5 - 1.4) * k + Math.sin(k * Math.PI) * q.dur * 1.5; if (k >= 1) this.arrive(); }
    else if (!p || T < p.t) { if (b.held == null) { const P = this.path, u = T / 0.04, i = Math.min(P.length - 1, u | 0), n = P[Math.min(P.length - 1, i + 1)], c = P[i], k = Math.min(1, u - i); b.vx = (n[0] - c[0]) / 0.04; b.vz = (n[2] - c[2]) / 0.04; b.vy = (n[1] - c[1]) / 0.04; b.x = c[0] + (n[0] - c[0]) * k; b.y = c[1] + (n[1] - c[1]) * k; b.z = c[2] + (n[2] - c[2]) * k; if (i > this.pi && i > 0 && c[1] < 0.05 && P[i - 1][1] > 0.09) this.emit('bounce', { v: (P[i - 1][1] - c[1]) / 0.04, x: b.x, z: b.z }); this.pi = i; if (this.rope && u >= P.length - 1) { const six = this.rope?.six; this.run = { on: false, p: 0, v: 1, n: 0, q: 0 }; this.score(six ? 6 : 4, six ? 'six' : 'four'); this.emit(six ? 'six' : 'four', { x: b.x, z: b.z }); this.dead = 2.3; return; } } }
    else if (!p.done) { p.done = true; b.x = p.x; b.z = p.z; b.vx = b.vy = b.vz = 0; const f = p.f; f.x += (p.x - f.x) * 0.55; f.z += (p.z - f.z) * 0.55; if (p.air && p.catch && !this.noball && !this.drill.safe) { b.held = f.i; this.act(f, 'catch', 1.2); this.emit('catch', { i: f.i }); return this.out('caught', f.i === 1 ? 'Caught behind' : f.i === 0 ? 'Caught and bowled' : 'Caught'); } if (p.air) { b.y = 0.04; p.pick = T + 1.15; p.back += 1.1; this.act(f, 'dive', 0.9); this.emit('drop'); } else { p.pick = T + (p.stretch > 0.93 ? 0.7 : 0.38); this.act(f, p.stretch > 0.93 ? 'dive' : 'pick', p.stretch > 0.93 ? 0.75 : 0.45); b.held = f.i; this.emit('field1', { i: f.i }); } }
    else if (T >= p.pick) { const f = p.f; b.held = null; const end = this.run.on || f.i !== 1 ? p.end : END, d = hyp(p.x - end, p.z); this.act(f, 'throw', 0.5); f.face = Math.atan2(-p.z, end - p.x); this.thrown = { x: p.x, z: p.z, tx: end, tz: 0, t: 0, dur: Math.max(0.12, d / 26) }; this.emit('throw'); }
    // fielders
    for (const f of this.fielders) {
      if (p && f === p.f && !p.done) { this.go(f, p.x, p.z, clamp((hyp(p.x - f.x, p.z - f.z) - 0.6) / Math.max(0.1, p.t - T), 1.5, 9), dt, 0.3); if (p.air && p.t - T < 0.35 && f.act !== 'catch') this.act(f, 'catch', 1.2); continue; } if (f.act === 'dive' || f.act === 'pick' || f.act === 'throw' || (p && f === p.f)) { f.vx *= 0.85; f.vz *= 0.85; continue; }
      if (f.i === 1) { this.go(f, END + 0.75, -0.35, 6, dt); } else if (f === bw) { if (f.act === 'bowl' && f.actT < 0.8) { f.x += dt * 2.5; f.vx = 2.5; continue; } this.go(f, -END - 0.7, -0.5, 5.5, dt); } else { if (f.act === 'ready') f.act = ''; const tx = p ? p.x : b.x, tz = p ? p.z : b.z, d = hyp(tx - f.x, tz - f.z); if (d < 26 && T > 0.3) this.go(f, f.x + (tx - f.x) * 0.35, f.z + (tz - f.z) * 0.35, 3.6, dt, 2); else { f.vx *= 0.9; f.vz *= 0.9; } }
      if (hyp(f.vx, f.vz) < 0.7) this.turn(f, Math.atan2(b.z - f.z, b.x - f.x), dt * 7);
    }
    void was;
  }
  arrive() { // the throw reaches the stumps
    const q = this.thrown, r = this.run, end = q.tx; this.thrown = null; const b = this.ball; b.held = end > 0 ? 1 : 0; const k = this.fielders[b.held]; k.x = end + Math.sign(end) * 0.7; k.z = -0.3; this.act(k, 'gather', 0.6); this.emit('gather');
    if (r.on && r.p > 0.03 && r.p < 0.965 && !this.drill.safe && !(this.net === 'bat')) { const strikerNear = (end > 0) === (this.swapEnds ? r.p > 0.5 : r.p < 0.5), who = strikerNear ? this.inn.s : this.inn.ns, n = r.n; this.emit('stumps'); r.on = false; r.q = 0; this.out('runout', 'Run out', who, n); if (n % 2) [this.inn.s, this.inn.ns] = [this.inn.ns, this.inn.s]; return; }
    if (r.on) { r.q = 0; this.dead = (r.v > 0 ? 1 - r.p : r.p) * RUN_TIME + 0.5; return; } this.dead = 0.55;
  }
  settle() { this.score(this.run.n); }
  snap() { const f = p => [p.x, p.z, p.face, hyp(p.vx, p.vz), p.act, p.actT, p.dur, p.side, p.shot || null]; const b = this.ball; return { b: [b.x, b.y, b.z], held: b.held, st: this.state, p: [...this.fielders.map(f), ...this.batters.map(f), f(this.ump)], hit: !!this.hit, out: this.result?.kind === 'wicket' && this.result.how === 'bowled' }; }
}
