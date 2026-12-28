// Match engine. No rendering or DOM here, so it can run in Node for tests.
export const L = 20, W = 12.5, GW = 2.6, GH = 2.3, G = 15, DRAG = 0.7;
export const LEVELS = [
  { name: 'Sunday Stroll', note: 'Room to run. Good for a first match.', speed: 0.84, think: 0.75, steal: 0.7, err: 1.5, save: 0.62 },
  { name: 'Dockside Derby', note: 'They pass, press and pick their moment.', speed: 0.95, think: 0.42, steal: 1.3, err: 0.95, save: 0.76 },
  { name: 'Harbour Legends', note: 'Fast feet, tight marking, corner finishes.', speed: 1.03, think: 0.24, steal: 2.0, err: 0.6, save: 0.86 },
];
// Shot power: below the band is weak, inside it is accurate, above it is wild.
export const GOLD = [0.62, 0.86], CHARGE = 1.0, AIM = GW - 0.45;
const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
const hyp = Math.hypot;
export const blankInput = () => ({ mx: 0, mz: 0, pass: false, through: false, shoot: false, lob: false, dash: false, swap: false });

const SLOTS = {
  1: [[-0.15, 0]],
  2: [[-0.35, -0.3], [0.15, 0.3]],
  3: [[-0.5, 0], [0.05, -0.55], [0.15, 0.55]],
  4: [[-0.55, 0], [-0.1, -0.6], [-0.1, 0.6], [0.35, 0]],
};

export class Sim {
  constructor(o = {}) {
    this.size = o.size ?? 3;                 // outfield players per side
    this.sizes = o.sizes ?? [this.size, this.size];
    this.keepers = o.keepers ?? [true, true];
    this.level = LEVELS[o.level ?? 1];
    this.humans = o.humans ?? [true, false]; // which teams are player controlled
    this.duration = o.duration ?? 90;        // 0 = no clock
    this.seed = o.seed ?? (Math.random() * 1e9) | 0;
    this.score = [0, 0]; this.time = this.duration; this.golden = false;
    this.events = []; this.state = 'kickoff'; this.stateT = 0; this.t = 0;
    this.prev = [blankInput(), blankInput()];
    this.stats = [{ shots: 0, passes: 0, steals: 0 }, { shots: 0, passes: 0, steals: 0 }];
    this.players = [];
    for (let t = 0; t < 2; t++) {
      if (this.keepers[t]) this.players.push(this.mk(t, true, 0));
      for (let i = 0; i < this.sizes[t]; i++) this.players.push(this.mk(t, false, i));
    }
    this.players.forEach((p, i) => (p.id = i));
    this.ball = { x: 0, y: 0, z: 0, vx: 0, vy: 0, vz: 0, owner: null, last: null, kind: '', to: null, from: null };
    this.ctrl = [null, null]; this.charge = [0, 0]; this.charging = [false, false]; this.aim = [0, 0]; this.flick = [0, 0]; this.stage = 0;
    this.kickoff(o.first ?? 0);
  }
  rnd() { let t = (this.seed = (this.seed + 0x6d2b79f5) | 0); t = Math.imul(t ^ (t >>> 15), 1 | t); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; }
  mk(team, gk, slot) {
    return { team, gk, slot, x: 0, z: 0, y: 0, vx: 0, vz: 0, face: team ? Math.PI : 0, act: '', actT: 0, actDur: 0, stun: 0, noPick: 0, cd: 0, prot: 0, stamina: 1, think: this.rnd?.() ?? 0, run: 0, wind: 0, hold: 0, react: 0, volley: 0, burst: 0, mode: 'normal', side: 1 };
  }
  emit(type, d = {}) { this.events.push({ type, ...d }); }
  dir(t) { return t ? -1 : 1; }
  team(t, gk = false) { return this.players.filter(p => p.team === t && (gk || !p.gk)); }
  keeper(t) { return this.players.find(p => p.team === t && p.gk); }
  isHuman(p) { return this.humans[p.team] && this.ctrl[p.team] === p; }
  setAct(p, act, dur) { p.act = act; p.actT = 0; p.actDur = dur; }

  kickoff(team) {
    this.state = 'kickoff'; this.stateT = 0;
    for (const p of this.players) {
      const d = this.dir(p.team);
      if (p.gk) { p.x = -d * (L - 0.7); p.z = 0; }
      else { const [sx, sz] = SLOTS[this.sizes[p.team]][p.slot]; p.x = d * Math.min(-2.8, -L * 0.42 + sx * L * 0.6); p.z = sz * W * 0.8; }
      p.vx = p.vz = p.y = 0; p.face = d > 0 ? 0 : Math.PI; p.stun = p.cd = p.noPick = p.run = p.wind = p.hold = p.volley = p.burst = 0; p.act = ''; p.stamina = 1;
    }
    const t = this.team(team), k = t[t.length - 1], b = this.ball;
    Object.assign(b, { x: 0, y: 0, z: 0, vx: 0, vy: 0, vz: 0, owner: null, to: null, from: null, kind: '' });
    if (k) { k.x = -this.dir(team) * 0.5; k.z = 0; this.give(k); }
    for (let i = 0; i < 2; i++) this.ctrl[i] = this.nearest(i, 0, 0);
    this.charge = [0, 0]; this.charging = [false, false];
  }
  nearest(team, x, z, skip) {
    let best = null, bd = 1e9;
    for (const p of this.players) if (p.team === team && !p.gk && p !== skip) { const d = hyp(p.x - x, p.z - z) + (p.stun > 0 ? 3 : 0); if (d < bd) { bd = d; best = p; } }
    return best;
  }
  give(p) {
    const b = this.ball, was = b.last;
    if (b.to && was && was !== p) {
      if (was.team === p.team) { this.stats[p.team].passes++; this.emit('passDone', { kind: b.kind, from: was, to: p, want: b.to }); }
      else this.emit('intercept', { by: p });
    } else if (was && was.team !== p.team) this.emit('gain', { by: p });
    b.owner = p; b.last = p; b.to = null; b.kind = ''; b.vx = b.vy = b.vz = 0; b.y = p.gk ? 0.9 : 0;
    p.prot = 0.4; p.think = 0.15 + this.rnd() * 0.25; p.wind = 0;
    if (p.gk) { p.hold = 0.9; } else this.ctrl[p.team] = p;
    const o = 1 - p.team;
    if (this.humans[o]) { const c = this.ctrl[o], n = this.nearest(o, p.x, p.z); if (!c || (n && hyp(c.x - p.x, c.z - p.z) > hyp(n.x - p.x, n.z - p.z) + 3)) this.ctrl[o] = n; }
    this.charging[p.team] = false; this.charge[p.team] = 0;
  }
  release(p, kind, to = null) {
    const b = this.ball; b.owner = null; b.last = p; b.kind = kind; b.to = to; b.from = p; b.curl = 0; p.noPick = 0.45;
    if (to && !to.gk) this.ctrl[p.team] = to;
    const i = this.inp?.[p.team]; this.passDir = i ? { mx: i.mx, mz: i.mz } : null;
  }
  predict(t) {
    const b = this.ball; let x = b.x, z = b.z, y = b.y, vy = b.vy, vx = b.vx, vz = b.vz, left = t;
    if (y > 0.02 || vy > 0.1) {
      const land = (vy + Math.sqrt(vy * vy + 2 * G * Math.max(0, y))) / G, a = Math.min(land, t);
      x += vx * a; z += vz * a; y = Math.max(0, y + vy * a - 0.5 * G * a * a); left = t - a; vx *= 0.7; vz *= 0.7;
    }
    const f = (1 - Math.exp(-DRAG * left)) / DRAG;
    return { x: clamp(x + vx * f, -L, L), z: clamp(z + vz * f, -W, W), y };
  }
  intercept(p, sp) {
    for (let t = 0; t < 2.6; t += 0.08) { const q = this.predict(t); if (q.y < 1.3 && hyp(q.x - p.x, q.z - p.z) - 0.6 <= sp * t) return q; }
    return this.predict(1.6);
  }
  lane(ax, az, bx, bz, team) {
    let m = 9; const dx = bx - ax, dz = bz - az, l2 = dx * dx + dz * dz || 1;
    for (const o of this.players) if (o.team !== team) { const u = clamp(((o.x - ax) * dx + (o.z - az) * dz) / l2, 0.08, 1); m = Math.min(m, hyp(ax + dx * u - o.x, az + dz * u - o.z)); }
    return m;
  }
  pickMate(p, mx, mz, far = false) {
    const aimed = hyp(mx, mz) > 0.2, a = aimed ? Math.atan2(mz, mx) : p.face; let best = null, bs = -1e9;
    for (const q of this.players) {
      if (q.team !== p.team || q === p || q.gk) continue;
      const dx = q.x - p.x, dz = q.z - p.z, d = hyp(dx, dz) || 1, c = Math.cos(Math.atan2(dz, dx) - a);
      const s = c * (aimed ? 6 : 2.5) + Math.min(3, this.lane(p.x, p.z, q.x, q.z, p.team)) * 0.7 - Math.abs(d - (far ? 14 : 8)) * 0.12 + dx * this.dir(p.team) * 0.08;
      if (s > bs) { bs = s; best = q; }
    }
    return best;
  }
  kickTo(p, x, z, arrive = 5) {
    const b = this.ball, dx = x - b.x, dz = z - b.z, d = hyp(dx, dz) || 1, v = Math.min(24, arrive + DRAG * d);
    b.vx = dx / d * v; b.vz = dz / d * v; b.vy = 0; b.y = 0; p.face = Math.atan2(dz, dx); this.setAct(p, 'kick', 0.32); this.emit('kick', { p, power: v / 24 });
  }
  loft(p, x, z) {
    const b = this.ball, d = hyp(x - b.x, z - b.z), T = clamp(0.75 + d * 0.035, 0.8, 1.5);
    b.vx = (x - b.x) / T; b.vz = (z - b.z) / T; b.vy = G * T / 2; p.face = Math.atan2(z - b.z, x - b.x); this.setAct(p, 'kick', 0.36); this.emit('kick', { p, power: 0.6 });
  }
  pass(p, mx, mz) {
    const q = this.pickMate(p, mx, mz);
    if (!q) { this.release(p, 'pass'); this.kickTo(p, p.x + Math.cos(p.face) * 9, p.z + Math.sin(p.face) * 9); return; }
    const t = hyp(q.x - p.x, q.z - p.z) / 12;
    this.release(p, 'pass', q); this.kickTo(p, clamp(q.x + q.vx * t, -L + 1, L - 1), clamp(q.z + q.vz * t, -W + 0.6, W - 0.6)); q.run = 0;
  }
  through(p, mx, mz) {
    const q = this.pickMate(p, mx, mz); if (!q) return this.pass(p, mx, mz);
    const d = this.dir(p.team); this.release(p, 'through', q);
    this.kickTo(p, clamp(q.x + d * 6 + q.vx * 0.3, -L + 2, L - 3), clamp(q.z * 0.9 + mz * 1.5, -W + 1, W - 1), 3.2); q.run = 1.4;
  }
  lob(p, mx, mz) {
    const q = this.pickMate(p, mx, mz, true); this.release(p, 'lob', q);
    if (q) this.loft(p, clamp(q.x + q.vx * 0.6 + this.dir(p.team) * 1, -L + 2, L - 2.5), clamp(q.z + q.vz * 0.6, -W + 0.8, W - 0.8));
    else this.loft(p, p.x + Math.cos(p.face) * 10, clamp(p.z + Math.sin(p.face) * 10, -W, W));
  }
  // Where a shot of this power goes. Shared by the aiming star and the kick itself.
  flight(p, charge, tz, h = 0.3 + charge * 1.35 + (charge > 0.93 ? 0.9 : 0), boost = 0) {
    const b = this.ball, v = 13 + Math.min(charge, 0.9) * 11 + boost, dx = this.dir(p.team) * L - b.x, dz = tz - b.z, T = (hyp(dx, dz) || 1) / v;
    return { x: b.x, y: b.y, z: b.z, tz, h, v, T, vx: dx / T, vz: dz / T, vy: (Math.max(0.15, h) - b.y + 0.5 * G * T * T) / T };
  }
  corner(p) { const k = this.keeper(1 - p.team), s = k ? (Math.abs(k.z - p.z * 0.2) > 0.15 ? -Math.sign(k.z - p.z * 0.2) : -Math.sign(p.z)) : -Math.sign(p.z); return (s || -1) * 1.6; }
  preview(t) { const p = this.ctrl[t]; return this.charging[t] && p && this.ball.owner === p ? this.flight(p, this.charge[t], this.aim[t]) : null; }
  // aim is -1..1 across the goal, or an exact spot when o.exact is set. curl bends the ball back onto its target.
  shoot(p, charge, aim, err = 0, style = 'kick', o = {}) {
    const b = this.ball, d = this.dir(p.team), k = this.keeper(1 - p.team);
    let tz = o.exact ? aim : Math.abs(aim) > 0.15 ? aim * AIM : (k && Math.abs(k.z - p.z) > 0.2 ? Math.sign(p.z - k.z) : (this.rnd() < 0.5 ? -1 : 1)) * 1.2;
    const good = charge >= GOLD[0] && charge <= GOLD[1];
    const slack = err + (good ? 0.12 : charge > GOLD[1] ? 1.1 : 0.5) + Math.max(0, hyp(d * L - p.x, p.z) - 11) * 0.07;
    tz += (this.rnd() * 2 - 1) * slack;
    const h = 0.3 + charge * 1.35 + (charge > 0.93 ? 0.9 : 0) + (this.rnd() - 0.5) * slack * 0.5, f = this.flight(p, charge, tz, h, style === 'bicycle' ? 3 : 0), { v, T } = f, bend = (o.curl || 0) * 15;
    this.release(p, 'shot'); b.curl = bend; b.vx = f.vx; b.vz = f.vz - bend * T / 2; b.vy = f.vy;
    p.face = Math.atan2(f.vz, f.vx); this.setAct(p, style, style === 'bicycle' ? 0.95 : 0.4);
    if (k) { k.react = 0.12 + this.rnd() * 0.16; k.beaten = this.rnd() > this.saveOdds(1 - p.team, v, good, style) - clamp(Math.abs(tz - k.z) - 1.3, -1, 1.5) * 0.12; }
    this.stats[p.team].shots++; this.emit('shot', { p, power: v / 28, good, style, curl: o.curl || 0, human: this.humans[p.team] });
  }
  saveOdds(t, v, good, style) { return (this.humans[t] ? 0.76 : this.level.save) + (good ? -0.12 : 0.12) - (v - 18) * 0.018 - (style === 'kick' ? 0 : 0.15); }
  tryVolley(p, aim, err = 0.1) {
    const b = this.ball; if (b.owner || p.stun > 0 || b.y < 0.55 || b.y > 2.7 || hyp(b.x - p.x, b.z - p.z) > 1.5) return false;
    if (hyp(this.dir(p.team) * L - p.x, p.z) > 17) return false;
    const away = Math.cos(p.face) * this.dir(p.team) < 0.3; this.shoot(p, 0.74, aim, err, away || b.y > 1.25 ? 'bicycle' : 'volley'); p.volley = 0; return true;
  }
  startSlide(p, x, z) {
    if (p.cd > 0 || p.stun > 0) return; const a = Math.atan2(z - p.z, x - p.x); p.face = a; p.vx = Math.cos(a) * 9.5; p.vz = Math.sin(a) * 9.5; p.cd = 1.5; this.setAct(p, 'slide', 0.55); this.emit('slide', { p });
  }
  steal(p, how) {
    const v = this.ball.owner; this.stats[p.team].steals++; v.stun = how === 'slide' ? 0.75 : 0.35; v.noPick = 0.8; v.cd = Math.max(v.cd, 0.6); if (how === 'slide') this.setAct(v, 'fall', 0.75);
    this.emit('steal', { by: p, from: v, how });
    if (how === 'slide') { const b = this.ball; b.owner = null; b.last = p; b.to = null; b.kind = 'loose'; b.vx = Math.cos(p.face) * 4; b.vz = Math.sin(p.face) * 4; p.noPick = 0.3; }
    else this.give(p);
  }

  step(dt, inputs = []) {
    this.t += dt; this.stateT += dt; this.inp = inputs;
    if (this.state === 'kickoff') { if (this.stateT > 1.3) { this.state = 'play'; this.emit('whistle'); } this.tickActs(dt); this.prev = [0, 1].map(i => ({ ...(inputs[i] || blankInput()) })); return; }
    if (this.state === 'over') { this.tickActs(dt); return; }
    if (this.state === 'goal') { this.moveBall(dt); this.tickActs(dt); for (const p of this.players) { p.x += p.vx * dt; p.z += p.vz * dt; p.vx *= 0.94; p.vz *= 0.94; } return; }
    if (this.duration) {
      if (!this.golden) this.time -= dt; else this.time += dt;
      if (this.time <= 0 && !this.golden) {
        this.time = 0;
        if (this.score[0] === this.score[1]) { this.golden = true; this.emit('golden'); }
        else { this.state = 'over'; this.stateT = 0; this.emit('over'); return; }
      }
    }
    this.tickActs(dt);
    for (let i = 0; i < 2; i++) if (this.humans[i]) this.human(i, inputs[i] || blankInput(), dt);
    for (const p of this.players) { if (p.stun > 0 || p.act === 'slide') continue; if (p.gk) this.keeperAI(p, dt); else if (!this.isHuman(p)) this.fieldAI(p, dt); }
    this.movePlayers(dt); this.contacts(dt); this.moveBall(dt); this.pickups();
    for (let i = 0; i < 2; i++) this.prev[i] = { ...(inputs[i] || blankInput()) };
  }
  tickActs(dt) {
    for (const p of this.players) {
      if (p.act) { p.actT += dt; if (p.actT >= p.actDur) { if (p.act === 'slide') p.stun = Math.max(p.stun, 0.35); p.act = ''; } }
      for (const k of ['stun', 'noPick', 'cd', 'prot', 'run', 'react', 'volley', 'burst']) if (p[k] > 0) p[k] = Math.max(0, p[k] - dt);
    }
  }
  steer(p, tx, tz, sp, dt, slow = true) {
    const dx = tx - p.x, dz = tz - p.z, d = hyp(dx, dz), v = slow ? Math.min(sp, d * 4) : sp; this.drive(p, d > 0.08 ? dx / d * v : 0, d > 0.08 ? dz / d * v : 0, dt);
  }
  drive(p, vx, vz, dt) {
    const k = 1 - Math.exp(-dt * 9); p.vx += (vx - p.vx) * k; p.vz += (vz - p.vz) * k;
    if (hyp(vx, vz) > 0.5) this.turn(p, Math.atan2(vz, vx), dt * 11);
  }
  turn(p, a, k) { let d = a - p.face; d = Math.atan2(Math.sin(d), Math.cos(d)); p.face += d * Math.min(1, k); }
  topSpeed(p, dash) { return (this.humans[p.team] ? 1 : this.level.speed) * (dash ? 9.4 : 5.7) * (this.ball.owner === p ? 0.92 : 1); }

  human(t, inp, dt) {
    let p = this.ctrl[t]; const b = this.ball, pr = this.prev[t], hit = k => inp[k] && !pr[k]; if (!p) return;
    const atk = b.owner && b.owner.team === t, mine = b.owner === p, m = hyp(inp.mx, inp.mz), mx = m > 1 ? inp.mx / m : inp.mx, mz = m > 1 ? inp.mz / m : inp.mz;
    if (!atk && (hit('swap') || (hit('lob') && b.owner))) {
      const r = this.team(t).filter(q => q !== p).sort((a, c) => hyp(a.x - b.x, a.z - b.z) - hyp(c.x - b.x, c.z - b.z)); if (r[0]) { p = this.ctrl[t] = r[0]; this.emit('switch', { p }); }
    }
    if (atk && hit('swap')) { const q = this.pickMate(p, mx, mz); if (q) { q.run = 2.2; this.emit('runCall', { p: q }); } }
    if (p.stun > 0 || p.act === 'slide') return;
    p.stamina = Math.min(1, p.stamina + 0.3 * dt);
    if (hit('dash') && !p.burst && p.stamina >= 0.3 && !this.charging[t]) { const a = m > 0.2 ? Math.atan2(mz, mx) : p.face; p.burst = 0.42; p.stamina -= 0.3; p.face = a; p.vx = Math.cos(a) * 9; p.vz = Math.sin(a) * 9; this.emit('dash', { p }); }
    const sp = this.topSpeed(p, p.burst > 0);
    const stale = this.passDir && hyp(inp.mx - this.passDir.mx, inp.mz - this.passDir.mz) < 0.3;
    if (!b.owner && b.to === p && (m < 0.2 || stale)) { const q = this.intercept(p, sp); this.steer(p, q.x, q.z, sp, dt); }
    else if (!atk && b.owner && inp.pass) { const o = b.owner, g = -this.dir(t); this.steer(p, o.x + g * 0.5, o.z, sp, dt, false); }
    else if (p.burst > 0 && m < 0.2) this.drive(p, Math.cos(p.face) * sp, Math.sin(p.face) * sp, dt);
    else if (this.charging[t]) { this.drive(p, mx * 1.1, 0, dt); this.turn(p, Math.atan2(this.aim[t] - p.z, this.dir(t) * L - p.x), dt * 14); }
    else this.drive(p, mx * sp, mz * sp, dt);
    if (mine) {
      if (hit('pass')) return this.pass(p, mx, mz);
      if (hit('through')) return this.through(p, mx, mz);
      if (hit('lob')) return this.lob(p, mx, mz);
      if (hit('shoot')) { this.charging[t] = true; this.charge[t] = 0; this.aim[t] = this.corner(p); this.flick[t] = 0; }
      if (this.charging[t]) {
        // Up and down slide the star between the posts; a fresh flick just before release bends the shot.
        this.aim[t] = clamp(this.aim[t] + mz * 8.5 * dt, -AIM, AIM); const f = this.flick; f[t] = Math.abs(mz) > 0.5 && Math.abs(pr.mz) <= 0.5 ? Math.sign(mz) * 0.2 : Math.sign(f[t]) * Math.max(0, Math.abs(f[t]) - dt);
        if (inp.shoot) this.charge[t] = Math.min(1, this.charge[t] + dt / CHARGE); else { const c = this.charge[t]; this.charging[t] = false; this.charge[t] = 0; this.shoot(p, c, this.aim[t], 0, 'kick', { exact: true, curl: Math.sign(f[t]) }); }
      }
    } else {
      this.charging[t] = false; this.charge[t] = 0;
      if (!b.owner) { if (hit('shoot')) p.volley = 0.6; if (p.volley > 0) this.tryVolley(p, mz); }
      else if (!atk && !b.owner.gk) {
        if (hit('through')) this.startSlide(p, m > 0.2 ? p.x + mx : b.x, m > 0.2 ? p.z + mz : b.z);
        else if (hit('shoot') && p.cd <= 0) { p.cd = 0.7; this.setAct(p, 'kick', 0.3); if (hyp(b.x - p.x, b.z - p.z) < 1.5 && b.owner.prot <= 0 && this.rnd() < 0.7) this.steal(p, 'poke'); }
      }
    }
  }
  fieldAI(p, dt) {
    if (p.mode === 'idle') return this.drive(p, 0, 0, dt);
    const b = this.ball, d = this.dir(p.team), o = b.owner; let sp = this.topSpeed(p, false) * 0.97;
    if (p.mode === 'walk') return this.steer(p, p.x + Math.cos(this.t * 0.7 + p.id), p.z + Math.sin(this.t * 0.7 + p.id), 1, dt);
    if (o === p) return this.carrierAI(p, dt, sp);
    if (!o) {
      if (b.to === p || this.nearest(p.team, b.x, b.z) === p || (b.to && b.to.team !== p.team && this.nearest(p.team, b.to.x, b.to.z) === p)) {
        if (b.kind === 'lob' && b.to === p && !this.humans[p.team] && this.rnd() < 0.1) this.tryVolley(p, this.rnd() * 2 - 1, this.level.err * 0.6);
        const q = this.intercept(p, sp); return this.steer(p, q.x, q.z, sp * 1.08, dt);
      }
    }
    const atk = o ? o.team === p.team : b.last?.team === p.team, [sx, sz] = SLOTS[this.sizes[p.team]][p.slot];
    if (atk) {
      let tx = clamp(b.x * 0.65 + d * (sx * L * 0.62 + 5), -L + 3, L - 3.2), tz = clamp(sz * W + b.z * 0.12 + Math.sin(this.t * 0.8 + p.id * 2) * 1.4, -W + 1, W - 1);
      if (o && hyp(tx - o.x, tz - o.z) < 4) tz += tz >= o.z ? 3 : -3;
      if (p.run > 0) { tx = clamp(p.x + d * 7, -L + 2.5, L - 2.5); sp *= 1.25; }
      return this.steer(p, tx, clamp(tz, -W + 1, W - 1), sp, dt);
    }
    const tgt = o || b, presser = this.team(p.team).filter(q => !this.isHuman(q)).sort((a, c) => hyp(a.x - tgt.x, a.z - tgt.z) - hyp(c.x - tgt.x, c.z - tgt.z))[0];
    const human = this.humans[p.team], close = hyp(tgt.x - p.x, tgt.z - p.z);
    if (presser === p && o && !o.gk) {
      const off = human ? 2.2 : 0.35; if (!human && close < 2.2 && close > 1 && p.cd <= 0 && this.rnd() < dt * 0.22 * this.level.steal) return this.startSlide(p, b.x, b.z);
      return this.steer(p, o.x - d * off + o.vx * 0.15, o.z * (human ? 0.92 : 1) + o.vz * 0.15, sp * (human ? 0.95 : 1.02), dt, human);
    }
    let mark = null, md = 1e9; for (const q of this.players) if (q.team !== p.team && !q.gk && q !== o) { const s = hyp(q.x - p.x, q.z - p.z) + Math.abs(q.slot - p.slot) * 1.5; if (s < md) { md = s; mark = q; } }
    const gx = -d * L; let tx = clamp(b.x * 0.5 + d * (sx * L * 0.4 - 4), -L + 2.5, L - 2.5), tz = sz * W * 0.65 + b.z * 0.25;
    if (mark && md < 9) { tx = tx * 0.35 + (mark.x + (gx - mark.x) * 0.22) * 0.65; tz = tz * 0.35 + mark.z * 0.8 * 0.65; }
    this.steer(p, tx, tz, sp, dt);
  }
  carrierAI(p, dt, sp) {
    const d = this.dir(p.team), gd = hyp(d * L - p.x, p.z), foes = this.players.filter(q => q.team !== p.team && !q.gk);
    let near = 9, nq = null; for (const q of foes) { const s = hyp(q.x - p.x, q.z - p.z); if (s < near) { near = s; nq = q; } }
    if (p.wind > 0) { p.wind -= dt; this.drive(p, d * sp * 0.6, 0, dt); if (p.wind <= 0) { const k = this.keeper(1 - p.team), side = k ? (k.z > 0 ? -1 : 1) : 1; this.shoot(p, 0.63 + this.rnd() * 0.22, side * (0.55 + this.rnd() * 0.45), this.level.err); } return; }
    p.think -= dt;
    if (p.think <= 0) {
      p.think = this.level.think * (0.7 + this.rnd() * 0.6);
      const open = this.lane(p.x, p.z, d * L, 0, p.team === 0 ? 0 : 1);
      if (gd < 7.5 || (gd < 12 && open > 0.5 && this.rnd() < 0.45)) { p.wind = 0.22; return; }
      if (near < 2.4 || this.rnd() < 0.16) {
        let best = null, bs = near < 1.5 ? 0.4 : 1.5;
        for (const q of this.team(p.team)) if (q !== p) { const s = Math.min(3, this.lane(p.x, p.z, q.x, q.z, p.team)) + (q.x - p.x) * d * 0.12 - Math.abs(hyp(q.x - p.x, q.z - p.z) - 8) * 0.08; if (s > bs) { bs = s; best = q; } }
        if (best) { const ax = best.x - p.x, az = best.z - p.z, r = this.rnd(); if (this.lane(p.x, p.z, best.x, best.z, p.team) < 0.9 || (r < 0.2 && hyp(ax, az) > 9)) return this.lob(p, ax, az); return r > 0.78 ? this.through(p, ax, az) : this.pass(p, ax, az); }
      }
    }
    let ax = d, az = -p.z * 0.045 * (gd < 12 ? 2 : 1);
    if (nq && near < 3.5 && (nq.x - p.x) * d > -0.5) az += (p.z >= nq.z ? 1 : -1) * (3.5 - near) * 0.5;
    if (Math.abs(p.z) > W - 1.6) az = -Math.sign(p.z) * 0.7;
    const l = hyp(ax, az); this.drive(p, ax / l * sp, az / l * sp, dt);
  }
  keeperAI(p, dt) {
    const b = this.ball, d = this.dir(p.team), gx = -d * (L - 0.7);
    if (p.mode === 'idle') return this.drive(p, 0, 0, dt);
    if (b.owner === p) {
      p.hold -= dt; this.drive(p, 0, 0, dt); this.turn(p, d > 0 ? 0 : Math.PI, dt * 6);
      if (p.hold <= 0) { let best = null, s0 = -9; for (const q of this.team(p.team)) { const s = Math.min(4, this.lane(p.x, p.z, q.x, q.z, p.team)); if (s > s0) { s0 = s; best = q; } } if (best) { this.release(p, 'pass', best); b.x = p.x + d * 0.7; if (s0 < 1.4) this.loft(p, best.x, best.z); else this.kickTo(p, best.x, best.z, 6); } else { this.release(p, 'loose'); b.x = p.x + d * 0.7; this.kickTo(p, 0, 0, 3); } }
      return;
    }
    const inc = !b.owner && b.vx * -d > 7;
    if (inc) {
      if (p.react > 0) return this.drive(p, 0, 0, dt);
      const t = Math.max(0, (p.x - b.x) / b.vx), cz = b.z + b.vz * t, gap = cz - p.z;
      if (Math.abs(cz) < GW + 1.2) {
        if (Math.abs(gap) > 0.75 && t < 0.45 && p.act !== 'dive') { this.setAct(p, 'dive', 0.7); p.side = Math.sign(gap); }
        p.vx *= 0.8; p.vz = clamp(gap / Math.max(0.08, t), -8.5, 8.5) * (p.beaten ? 0.55 : 1); this.turn(p, d > 0 ? 0 : Math.PI, dt * 10); return;
      }
    }
    if (p.act === 'dive') { p.vz *= 0.9; p.vx *= 0.9; return; }
    const loose = !b.owner && hyp(b.x - gx, b.z) < 4.5 && b.last?.team !== undefined && b.y < 1.5 && !(b.to && b.to.team === p.team);
    if (loose) return this.steer(p, b.x, b.z, 5.8, dt);
    const out = b.owner && b.owner.team !== p.team && hyp(b.x - gx, b.z) < 7 ? 1.5 : 0.2;
    this.steer(p, gx + d * out, clamp(b.z * 0.33, -GW + 0.5, GW - 0.5), 4.2, dt);
    this.turn(p, Math.atan2(b.z - p.z, b.x - p.x), dt * 14);
  }
  movePlayers(dt) {
    const P = this.players;
    for (const p of P) {
      if (p.stun > 0) { p.vx *= Math.exp(-dt * 6); p.vz *= Math.exp(-dt * 6); }
      if (p.act === 'slide') { p.vx *= Math.exp(-dt * 1.6); p.vz *= Math.exp(-dt * 1.6); }
      p.x = clamp(p.x + p.vx * dt, -L + 0.3, L - 0.3); p.z = clamp(p.z + p.vz * dt, -W + 0.3, W - 0.3);
    }
    for (let i = 0; i < P.length; i++) for (let j = i + 1; j < P.length; j++) {
      const a = P[i], c = P[j]; let dx = c.x - a.x, dz = c.z - a.z, d = hyp(dx, dz); if (d < 0.7) { if (d < 1e-4) { dx = 1; dz = 0; d = 1; } const k = (0.7 - Math.min(d, 0.7)) / 2 / d; a.x -= dx * k; a.z -= dz * k; c.x += dx * k; c.z += dz * k; }
    }
  }
  contacts(dt) {
    const b = this.ball; let o = b.owner; if (!o || o.gk) return;
    for (const p of this.players) {
      if (p.team === o.team || p.stun > 0 || p.mode === 'idle') continue; const d = hyp(p.x - b.x, p.z - b.z);
      if (p.act === 'slide') { if (d < 1.05) { this.steal(p, 'slide'); return; } continue; }
      if (p.gk) { if (d < 1.0) { this.steal(p, 'keeper'); return; } continue; }
      if (d < 0.95 && o.prot <= 0 && p.cd <= 0) { const h = this.isHuman(p), r = h ? (this.prev[p.team].pass ? 2.6 : 1.1) : this.humans[p.team] ? 0.5 : this.level.steal; if (this.rnd() < r * dt) { this.steal(p, 'tackle'); return; } }
    }
  }
  moveBall(dt) {
    const b = this.ball, o = b.owner;
    if (o) {
      const r = o.gk ? 0.4 : 0.55 + 0.14 * Math.sin(this.t * 9) * Math.min(1, hyp(o.vx, o.vz) / 5), k = 1 - Math.exp(-dt * 22);
      b.x += (o.x + Math.cos(o.face) * r - b.x) * k; b.z += (o.z + Math.sin(o.face) * r - b.z) * k; b.y += ((o.gk ? 0.95 : 0) - b.y) * k; return;
    }
    if (b.curl) { if (b.kind === 'shot' && (b.y > 0 || b.vy > 0)) b.vz += b.curl * dt; else b.curl = 0; }
    const px = b.x; b.x += b.vx * dt; b.z += b.vz * dt;
    if (b.y > 0 || b.vy > 0) {
      b.vy -= G * dt; b.y += b.vy * dt;
      if (b.y <= 0) { b.y = 0; if (b.vy < -2) { this.emit('bounce', { v: -b.vy }); b.vy *= -0.52; } else b.vy = 0; b.vx *= 0.82; b.vz *= 0.82; }
    } else { const f = Math.exp(-DRAG * dt); b.vx *= f; b.vz *= f; }
    if (this.state === 'goal') { if (Math.abs(b.x) > L + 1.5) { b.x = Math.sign(b.x) * (L + 1.5); b.vx *= -0.1; b.vz *= 0.3; } b.z = clamp(b.z, -GW + 0.15, GW - 0.15); return; }
    if (Math.abs(b.x) >= L - 0.05) {
      const s = Math.sign(b.x), u = Math.abs(b.x - px) > 1e-6 ? clamp((s * L - px) / (b.x - px), 0, 1) : 1, z = b.z - b.vz * dt * (1 - u);
      const post = (Math.abs(Math.abs(z) - GW) < 0.16 && b.y < GH) || (Math.abs(b.y - GH) < 0.14 && Math.abs(z) < GW);
      if (Math.abs(z) < GW && b.y < GH && !post) { if (Math.abs(b.x) > L + 0.12) return this.goal(s > 0 ? 0 : 1); return; }
      b.x = s * (L - 0.06); b.vx *= -0.55; b.vz *= 0.85; this.emit(post ? 'post' : 'wall', { v: Math.abs(b.vx) }); if (b.kind === 'shot') b.kind = 'loose';
    }
    if (Math.abs(b.z) > W) { b.z = Math.sign(b.z) * W; b.vz *= -0.6; b.vx *= 0.9; this.emit('wall', { v: Math.abs(b.vz) }); }
  }
  goal(t) {
    const b = this.ball; this.score[t]++; this.state = 'goal'; this.stateT = 0; const s = b.last; b.vx *= 0.35; b.vz *= 0.35;
    this.emit('goal', { team: t, by: s && s.team === t ? s : null, own: !!s && s.team !== t, style: s?.act === 'bicycle' ? 'bicycle' : b.kind });
    for (const p of this.players) { if (p.team === t) this.setAct(p, 'cheer', 3); p.vx *= 0.4; p.vz *= 0.4; } this.lastGoal = t;
  }
  resume() { // after the goal celebration or replay
    if (this.state !== 'goal') return; if (this.golden) { this.state = 'over'; this.stateT = 0; this.emit('over'); } else this.kickoff(this.sizes[1 - this.lastGoal] ? 1 - this.lastGoal : this.lastGoal);
  }
  pickups() {
    const b = this.ball; if (b.owner || this.state !== 'play') return; const v = hyp(b.vx, b.vz); let best = null, bd = 1e9;
    for (const p of this.players) {
      if (p.noPick > 0 || p.stun > 0 || p.act === 'slide') continue; const d = hyp(p.x - b.x, p.z - b.z);
      if (p.gk) {
        const shot = b.last && b.last.team !== p.team, dive = p.act === 'dive';
        if (d < (dive ? 1.15 : 0.9) && b.y < 2.35 && p.mode !== 'idle') {
          if (!shot && b.kind !== 'loose' && b.to && b.to !== p) continue;
          if (v > 9 && p.beaten && b.kind === 'shot') continue;
          if (v > 19 && this.rnd() < 0.55) { this.emit('save', { p, parry: true }); b.vx *= -0.35; b.vz = (Math.sign(b.z - p.z) || 1) * 6; b.vy = 3; b.kind = 'loose'; b.last = p; b.to = null; p.noPick = 0.5; return; }
          if (v > 9) this.emit('save', { p }); b.to = null; this.give(p); return;
        }
        continue;
      }
      if (d < 0.8 && b.y < 1.15 && d < bd && !(p.volley > 0 && b.y > 0.5)) { bd = d; best = p; }
    }
    if (!best || best.mode === 'idle' && best.team !== b.last?.team) return;
    if (v > 14 && b.last && b.last.team !== best.team) { b.vx *= -0.25; b.vz = b.vz * 0.3 + (this.rnd() - 0.5) * 6; b.vy = 2.5; b.kind = 'loose'; b.last = best; b.to = null; best.noPick = 0.25; this.emit('block', { p: best }); return; }
    this.give(best);
  }
  view() { const b = this.ball; return { b: [b.x, b.y, b.z], p: this.players.map(p => [p.x, p.z, p.face, hyp(p.vx, p.vz), p.act, p.actT, p.actDur, p.side, p.stun]) }; }
}
