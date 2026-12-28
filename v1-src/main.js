import * as THREE from 'three';
import { Sim, LEVELS, L, W, blankInput } from './sim.js'; import { LESSONS } from './lessons.js'; import { Avatar, KITS, toon } from './avatar.js'; import { World } from './world.js'; import * as snd from './audio.js';
const $ = id => document.getElementById(id), sfx = snd.sfx, clamp = (v, a, b) => Math.max(a, Math.min(b, v));
let saved = {}; try { saved = JSON.parse(localStorage.getItem('harbour-kicks') || '{}'); } catch {}
const opt = { level: 0, size: 3, keys: 0, night: false, mute: false, cam: 0, done: 0, ...saved }; const save = () => { try { localStorage.setItem('harbour-kicks', JSON.stringify(opt)); } catch {} };

// ---------- controls ----------
const ACT = ['pass', 'through', 'shoot', 'lob', 'dash', 'swap'];
const mk = (u, d, l, r, pass, through, shoot, lob, dash, swap) => ({ u, d, l, r, pass, through, shoot, lob, dash, swap });
const SOLO = [mk('ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', 'KeyS', 'KeyW', 'KeyD', 'KeyA', 'Space', 'KeyQ'), mk('KeyW', 'KeyS', 'KeyA', 'KeyD', 'KeyJ', 'KeyI', 'KeyK', 'KeyL', 'Space', 'KeyU')];
const DUO = [mk('KeyW', 'KeyS', 'KeyA', 'KeyD', 'KeyF', 'KeyR', 'KeyG', 'KeyT', 'ShiftLeft', 'KeyQ'), mk('ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', 'KeyK', 'KeyI', 'KeyL', 'KeyO', 'Slash', 'KeyP')];
const keyName = c => ({ Space: 'Space', ShiftLeft: 'Shift', Slash: '/' }[c] || c.replace('Key', '').replace('Arrow', ''));
const moveName = m => (m.u === 'ArrowUp' ? 'Arrows' : 'WASD');
const held = new Set(), tapped = new Set();
const map = i => (mode === 'duo' ? DUO[i] : SOLO[opt.keys]);
let padPrev = [];
function read(i) {
  const m = map(i), o = blankInput(), on = c => held.has(c) || tapped.has(c); o.mx = on(m.r) - on(m.l); o.mz = on(m.d) - on(m.u); for (const a of ACT) o[a] = on(m[a]);
  const pads = [...(navigator.getGamepads?.() || [])].filter(Boolean), p = mode === 'duo' ? pads[pads.length > 1 ? i : 1 - i] : i ? null : pads[0];
  if (p) { const x = p.axes[0] || 0, y = p.axes[1] || 0; if (Math.hypot(x, y) > 0.25) { o.mx = x; o.mz = y; } const B = k => !!p.buttons[k]?.pressed; if (B(14)) o.mx = -1; if (B(15)) o.mx = 1; if (B(12)) o.mz = -1; if (B(13)) o.mz = 1; o.pass ||= B(0); o.shoot ||= B(1); o.lob ||= B(2); o.through ||= B(3); o.swap ||= B(4); o.dash ||= B(5) || B(7); }
  if (opt.cam === 2 && mode !== 'duo') { const { mx, mz } = o; o.mx = -mz; o.mz = mx; } return o;
}
// ---------- 3D ----------
const R = new THREE.WebGLRenderer({ canvas: $('c'), antialias: true, powerPreference: 'high-performance' }); R.shadowMap.enabled = true; R.shadowMap.type = THREE.PCFSoftShadowMap; R.toneMapping = THREE.NoToneMapping;
const scene = new THREE.Scene(); scene.fog = new THREE.Fog(0xffffff, 70, 260); const cam = new THREE.PerspectiveCamera(36, 1, 0.1, 500); let world;
const ballTex = (() => { const c = document.createElement('canvas'); c.width = 256; c.height = 128; const g = c.getContext('2d'); g.fillStyle = '#fff'; g.fillRect(0, 0, 256, 128); for (let y = 0; y < 3; y++) for (let x = 0; x < 5; x++) { g.fillStyle = (x + y) % 2 ? '#16233f' : '#ff5a3c'; g.beginPath(); for (let k = 0; k < 5; k++) g.lineTo((x + 0.5 + (y % 2) * 0.5) * 51 + Math.cos(k * 1.257) * 12, 24 + y * 40 + Math.sin(k * 1.257) * 11); g.fill(); } const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; return t; })();
const ball = new THREE.Mesh(new THREE.SphereGeometry(0.2, 20, 14), toon(0xffffff, { map: ballTex })); ball.castShadow = true; const bi = new THREE.Mesh(new THREE.SphereGeometry(0.228, 16, 12), new THREE.MeshBasicMaterial({ color: 0x16233f, side: THREE.BackSide })); ball.add(bi); scene.add(ball);
const flat = (g, c, o = 1) => { const m = new THREE.Mesh(g, new THREE.MeshBasicMaterial({ color: c, transparent: true, opacity: o, depthWrite: false })); m.rotation.x = -Math.PI / 2; m.renderOrder = 2; scene.add(m); return m; };
const drop = flat(new THREE.CircleGeometry(0.22, 20), 0x16233f, 0.4), landing = flat(new THREE.RingGeometry(0.42, 0.56, 28), 0xffffff, 0.9), goalRing = flat(new THREE.RingGeometry(1.15, 1.4, 40), 0xffc22e), runRing = flat(new THREE.RingGeometry(0.5, 0.62, 28), 0xfff4dc, 0.85);
const rings = [0xffffff, 0xffffff].map(c => flat(new THREE.RingGeometry(0.52, 0.7, 32), c)); const arrows = [0x2f66f0, 0xffc22e].map(c => { const m = new THREE.Mesh(new THREE.ConeGeometry(0.2, 0.34, 4), toon(c)); m.rotation.x = Math.PI; const o = new THREE.Mesh(new THREE.ConeGeometry(0.29, 0.48, 4), new THREE.MeshBasicMaterial({ color: 0xffffff, side: THREE.BackSide })); m.add(o); scene.add(m); return m; });
const trail = new THREE.InstancedMesh(new THREE.SphereGeometry(0.17, 8, 6), new THREE.MeshBasicMaterial({ color: 0xffffff, transparent: true, opacity: 0.35, depthWrite: false }), 14); trail.frustumCulled = false; scene.add(trail); const trailP = [];
const conf = new THREE.InstancedMesh(new THREE.PlaneGeometry(0.2, 0.13), new THREE.MeshBasicMaterial({ side: THREE.DoubleSide }), 140); conf.frustumCulled = false; conf.visible = false; scene.add(conf); const confP = []; { const c = new THREE.Color(); for (let i = 0; i < 140; i++) conf.setColorAt(i, c.set([0xff5a3c, 0xffc22e, 0x2f66f0, 0xfff4dc][i % 4])); }
const M = new THREE.Matrix4(), Q = new THREE.Quaternion(), V = new THREE.Vector3(), V2 = new THREE.Vector3(), E1 = new THREE.Euler();
function burst(x) { confP.length = 0; for (let i = 0; i < 140; i++) confP.push([x, 1 + Math.random() * 2, (Math.random() - 0.5) * 5, (Math.random() - 0.5) * 9 - Math.sign(x) * 3, 5 + Math.random() * 7, (Math.random() - 0.5) * 9, Math.random() * 6]); conf.visible = true; }

// ---------- game state ----------
let sim, avatars = [], mode = 'demo', screen = 'title', paused = false, clock = 0, acc = 0, buf = [], replay = null, lesson = null, fade = 0, shake = 0;
const look = new THREE.Vector3(), eye = new THREE.Vector3(0, 10, 24); let snap = true;
function load(s) { sim = s; avatars.forEach(a => scene.remove(a.root)); avatars = s.players.map((p, i) => { const a = new Avatar(p.slot + p.team * 4 + (p.gk ? 3 : 0) + (i % 2), KITS[p.team + (p.gk ? 2 : 0)], i); a.root.userData.p = p; scene.add(a.root); return a; }); buf = []; replay = null; $('rep').hidden = true; trailP.length = 0; snap = true; acc = 0; conf.visible = false; }
const demo = () => { mode = 'demo'; lesson = null; load(new Sim({ size: 3, level: 1, humans: [false, false], duration: 0 })); };
function start(m) {
  mode = m; paused = false; snd.unlock(); lesson = null;
  if (m === 'solo') load(new Sim({ size: opt.size, level: opt.level, humans: [true, false] })); if (m === 'duo') load(new Sim({ size: opt.size, level: 1, humans: [true, true] }));
  if (m === 'practice') load(new Sim({ sizes: [opt.size, 0], keepers: [false, true], level: 0, humans: [true, false], duration: 0 })); if (m === 'train') return startLesson(0); show(null); if (m !== 'practice') say('Kick off', 1.1);
}
function startLesson(i) { lesson = { i, t: 0, won: 0, bad: 0 }; load(LESSONS[i].setup()); show(null); const l = LESSONS[i], m = map(0), up = opt.cam === 2 ? m.l : m.u; $('ln').textContent = `${i + 1} of ${LESSONS.length}`; $('lt').textContent = l.title; $('lp').textContent = l.tip; $('lk').textContent = { move: moveName(m), slide: keyName(m.through), passUp: `${keyName(up)} + ${keyName(m.pass)}`, volley: `${keyName(m.lob)}, ${keyName(m.shoot)}` }[l.act] || keyName(m[l.act]); $('dots').innerHTML = LESSONS.map((_, k) => `<i class="${k <= i ? 'd' : ''}"></i>`).join(''); $('lesson').className = ''; }
let sayT; function say(t, d = 1.3, small) { const c = $('call'); c.textContent = t; c.className = ''; void c.offsetWidth; c.style.setProperty('--d', d + 's'); c.className = 'show' + (small ? ' small' : ''); clearTimeout(sayT); sayT = setTimeout(() => (c.className = ''), d * 1000); }
function onEvent(e) {
  const quiet = mode === 'demo'; if (e.type === 'goal') { world.hype = 1; burst(e.team === 0 ? L : -L); shake = quiet ? 0 : 0.35; } if (quiet) return;
  if (e.type === 'kick') sfx.kick(e.power); if (e.type === 'shot') { sfx.kick(1); if (e.style === 'bicycle') { say('Overhead!', 0.9, true); world.hype = 0.6; } } if (e.type === 'bounce') sfx.bounce(e.v); if (e.type === 'wall') sfx.wall(e.v); if (e.type === 'post') { sfx.post(); say('Off the post!', 0.9, true); shake = 0.15; }
  if (e.type === 'steal') { sfx.steal(); if (sim.humans[e.by.team] && e.how !== 'keeper') say('Won it!', 0.7, true); } if (e.type === 'slide') sfx.slide(); if (e.type === 'save') { sfx.save(); world.hype = 0.5; say(e.parry ? 'Tipped away!' : 'Saved!', 0.9, true); } if (e.type === 'switch') sfx.move(); if (e.type === 'whistle' && !lesson) sfx.whistle();
  if (e.type === 'golden') { sfx.whistle(); say('Next goal wins', 1.8, true); } if (e.type === 'goal') { e.team === 0 || mode === 'duo' ? sfx.goal() : sfx.concede(); say(e.own ? 'Own goal!' : e.style === 'bicycle' ? 'What a goal!' : 'Goal!', 1.9); } if (e.type === 'over') { sfx.over(); say('Full time', 1.6); setTimeout(() => { if (sim.state === 'over' && mode !== 'demo') show('result'); }, 1700); }
}
function tick() {
  const h = 1 / 60; if (replay) return; const inp = sim.humans.map((x, i) => (x ? read(i) : blankInput())); sim.step(h, inp); tapped.clear();
  buf.push(sim.view()); if (buf.length > 260) buf.shift(); const ev = sim.events.splice(0); ev.forEach(onEvent);
  if (lesson) {
    const l = LESSONS[lesson.i], s = lesson; s.t += h;
    if (s.won) { s.won += h; if (s.won > 1.5) { if (s.i + 1 < LESSONS.length) startLesson(s.i + 1); else { lesson = null; show('trained'); } } return; }
    if (l.done(sim, ev)) { s.won = h; $('lesson').className = 'win'; $('lt').textContent = 'Got it!'; sfx.star(); opt.done = Math.max(opt.done, s.i + 1); save(); return; }
    const o = sim.ball.owner; if (ev.some(e => e.type === 'intercept') || (!o && s.t > 1 && Math.hypot(sim.ball.vx, sim.ball.vz) < 0.8) || sim.state === 'goal' || (!o && sim.ball.to == null && s.t > 1)) s.bad += h; else s.bad = 0; if (s.bad > 1.6 || ev.some(e => e.type === 'intercept')) startLesson(s.i); return;
  }
  if (sim.state === 'goal' && sim.stateT > 1.7) { if (mode === 'duo' || mode === 'solo' || mode === 'practice') { const n = buf.length; replay = { a: buf, i: Math.max(0, n - 102 - 95), end: n - 60, side: Math.sign(buf[n - 1].b[0]) }; $('rep').hidden = false; snap = true; } else sim.resume(); }
}
function endReplay() { replay = null; $('rep').hidden = true; buf = []; snap = true; sim.resume(); }

// ---------- draw ----------
const lerp = (a, b, k) => a + (b - a) * k; const bPrev = new THREE.Vector3();
function frame(dt) {
  clock += dt; let v, rate = 1; if (replay) { replay.i += dt * 60 * 0.55; rate = 0.55; if (replay.i >= replay.end) { endReplay(); v = sim.view(); } else v = replay.a[replay.i | 0]; } else v = buf.length ? buf[buf.length - 1] : sim.view();
  const adt = paused ? 0 : dt * rate; v.p.forEach((p, i) => avatars[i]?.pose(p, adt, clock)); const [bx, by, bz] = v.b; V.set(bx, by + 0.2, bz); if (sim.ball.owner?.gk && !replay) V.y += 0.25;
  V2.subVectors(V, bPrev); if (V2.length() < 3) { const d = Math.hypot(V2.x, V2.z); if (d > 1e-4) ball.quaternion.premultiply(Q.setFromAxisAngle(new THREE.Vector3(V2.z / d, 0, -V2.x / d), d / 0.2)); } ball.position.copy(V); const spd = V2.length() / Math.max(dt, 0.004); bPrev.copy(V);
  drop.position.set(bx, 0.015, bz); drop.scale.setScalar(1 + by * 0.25); drop.material.opacity = 0.42 / (1 + by * 0.4); trailP.unshift(V.clone()); if (trailP.length > 14) trailP.pop(); trail.visible = spd > 11; if (trail.visible) { for (let i = 0; i < 14; i++) { const p = trailP[Math.min(i, trailP.length - 1)]; M.compose(p, Q.identity(), V2.setScalar(1 - i / 14)); trail.setMatrixAt(i, M); } trail.instanceMatrix.needsUpdate = true; }
  const b = sim.ball, live = !replay && mode !== 'demo'; landing.visible = live && !b.owner && b.kind === 'lob' && b.y > 0.2; if (landing.visible) { const T = (b.vy + Math.sqrt(b.vy * b.vy + 30 * b.y)) / 15; landing.position.set(b.x + b.vx * T, 0.02, b.z + b.vz * T); landing.scale.setScalar(1 + T); }
  goalRing.visible = live && !!lesson && !!LESSONS[lesson.i].ring; if (goalRing.visible) { const [x, z] = LESSONS[lesson.i].ring; goalRing.position.set(x, 0.02, z); goalRing.scale.setScalar(1 + Math.sin(clock * 5) * 0.06); }
  let mate = null; for (let i = 0; i < 2; i++) { const p = sim.ctrl[i], on = live && sim.humans[i] && p; rings[i].visible = arrows[i].visible = !!on; if (on) { rings[i].position.set(p.x, 0.02, p.z); arrows[i].position.set(p.x, 2.55 + Math.sin(clock * 5) * 0.07, p.z); arrows[i].rotation.y = clock * 2; if (b.owner === p && !mate) { const inp = read(i); mate = sim.pickMate(p, inp.mx, inp.mz); } } } runRing.visible = !!mate; if (mate) runRing.position.set(mate.x, 0.02, mate.z);
  if (conf.visible) { let any = false; confP.forEach((c, i) => { c[4] -= 9 * dt; c[3] *= 0.985; c[5] *= 0.985; if (c[1] > 0.03) { any = true; c[0] += c[3] * dt; c[1] = Math.max(0.03, c[1] + Math.max(-2.2, c[4]) * dt); c[2] += c[5] * dt; c[6] += dt * 6; } M.compose(V2.set(c[0], c[1], c[2]), Q.setFromEuler(E1.set(c[6], c[6] * 0.7, 0)), V.setScalar(1)); conf.setMatrixAt(i, M); }); conf.instanceMatrix.needsUpdate = true; }
  camera(dt, bx, by, bz); world.update(paused ? 0 : dt, clock); R.render(scene, cam); hud(mate, live);
}
function camera(dt, bx, by, bz) {
  const wide = cam.aspect, e = V, l = V2; let fov = 34;
  if (mode === 'demo') { const a = Math.sin(clock * 0.09) * 0.35; e.set(Math.sin(a) * 25 - 5, 6.6, Math.cos(a) * 25); l.set(-6.5 + bx * 0.12, 2.2, -2); fov = 40; }
  else if (replay) { const s = replay.side; e.set(s * (L - 7.5), 2.3, 9.5); l.set(bx, by * 0.6 + 0.9, bz); fov = 38; }
  else if (opt.cam === 2 && mode !== 'duo') { e.set(bx * 0.85 - 13, 8.2, bz * 0.55); l.set(bx * 0.85 + 5, 0, bz * 0.6); fov = 42; }
  else if (opt.cam === 1) { e.set(bx * 0.45, 25, 26); l.set(bx * 0.45, 0, 0.6); fov = 36; }
  else { const x = clamp(bx * 0.86, -13.5, 13.5); e.set(x, 9.4, 22 + bz * 0.22); l.set(x, 0.9, bz * 0.34 - 1.4); fov = 33; }
  if (wide < 1.4) fov *= 1.4 / wide * 0.85 + 0.15; const k = snap ? 1 : 1 - Math.exp(-dt * (replay ? 9 : 4.5)); eye.lerp(e, k); look.lerp(l, k); snap = false; cam.position.copy(eye); shake = Math.max(0, shake - dt); if (shake) { cam.position.x += Math.sin(clock * 70) * shake * 0.25; cam.position.y += Math.cos(clock * 83) * shake * 0.2; } cam.lookAt(look); fov = Math.min(fov, 75); if (Math.abs(cam.fov - fov) > 0.05) { cam.fov = fov; cam.updateProjectionMatrix(); }
}
const tags = $('tags'), pows = [0, 1].map(() => { const d = document.createElement('div'); d.className = 'pow'; d.innerHTML = '<i></i>'; tags.append(d); return d; }), shout = document.createElement('div'); shout.className = 'shout'; shout.textContent = 'Here!'; tags.append(shout);
const place = (el, x, y, z) => { V.set(x, y, z).project(cam); el.style.transform = `translate(${(V.x + 1) / 2 * innerWidth}px,${(1 - V.y) / 2 * innerHeight}px)`; }; let last = {};
const text = (id, t) => { if (last[id] !== t) { last[id] = t; $(id).textContent = t; } };
function hud(mate, live) {
  const on = live && !screen; $('hud').hidden = mode === 'demo' || screen === 'result' || screen === 'trained'; $('lesson').hidden = !lesson || !!screen; document.querySelector('.board').hidden = !!lesson || mode === 'practice'; $('radar').hidden = !!lesson;
  pows.forEach((d, i) => { const p = sim.ctrl[i], c = sim.charge[i]; d.hidden = !(on && p && sim.charging[i]); if (!d.hidden) { place(d, p.x, -0.15, p.z); d.firstChild.style.width = c * 100 + '%'; d.className = 'pow' + (c >= 0.45 && c <= 0.85 ? ' g' : c > 0.85 ? ' o' : ''); } }); shout.hidden = !(on && mate); if (mate) place(shout, mate.x, 2.5, mate.z);
  if (mode === 'demo') return; text('s0', String(sim.score[0])); text('s1', String(sim.score[1])); const s = Math.ceil(sim.time); text('clock', sim.golden ? 'Golden' : `${s / 60 | 0}:${String(s % 60).padStart(2, '0')}`); $('clock').className = sim.duration && (sim.golden || s <= 10) ? 'hot' : '';
  if (mode !== 'duo') { const m = map(0), o = sim.ball.owner, atk = !o || o.team === 0, k = [[moveName(m), 'Move'], ...(atk ? [[keyName(m.pass), 'Pass'], [keyName(m.through), 'Through'], [keyName(m.shoot), 'Shoot'], [keyName(m.lob), 'Lob']] : [[keyName(m.pass), 'Press'], [keyName(m.through), 'Slide'], [keyName(m.shoot), 'Poke'], [keyName(m.lob), 'Switch']]), [keyName(m.dash), 'Dash'], ['Esc', 'Pause']], j = JSON.stringify(k); if (last.k !== j) { last.k = j; $('keys').innerHTML = k.map(([a, b]) => `<span><kbd>${a}</kbd>${b}</span>`).join(''); } } $('keys').hidden = mode === 'duo' || !!screen || !!replay;
  const g = $('radar').getContext('2d'), X = x => 120 + x * 5.6, Z = z => 75 + z * 5.6; g.clearRect(0, 0, 240, 150); g.fillStyle = '#16233fe6'; g.beginPath(); g.roundRect(0, 0, 240, 150, 16); g.fill(); g.strokeStyle = '#fff4dc88'; g.lineWidth = 2; g.strokeRect(X(-L), Z(-W), L * 11.2, W * 11.2); g.beginPath(); g.moveTo(X(0), Z(-W)); g.lineTo(X(0), Z(W)); g.stroke();
  for (const p of sim.players) { g.fillStyle = p.team ? '#ffc22e' : '#6d9bff'; g.beginPath(); g.arc(X(p.x), Z(p.z), p.gk ? 4.5 : 6, 0, 7); g.fill(); if (sim.isHuman(p)) { g.strokeStyle = '#fff'; g.lineWidth = 3; g.stroke(); } } g.fillStyle = '#fff'; g.beginPath(); g.arc(X(sim.ball.x), Z(sim.ball.z), 4, 0, 7); g.fill();
}
// ---------- menus ----------
let items = [], sel = 0; const card = (id, t, s = '') => `<li><button class="opt" data-a="${id}"><span><b>${t}</b>${s ? `<small>${s}</small>` : ''}</span></button></li>`;
const screens = {
  title: () => `<div class="home"><h1 class="logo"><span>Harbour</span><span>Kicks</span></h1><ul class="list">${card('train', 'Training', opt.done ? `${opt.done} of ${LESSONS.length} lessons done` : 'Start here. Nine quick lessons')}${card('solo?', 'Quick match', 'You against the computer')}${card('duo?', 'Two players', 'One keyboard, or add a gamepad')}${card('practice', 'Free practice', 'Just you, your team and a keeper')}${card('help', 'Controls')}</ul></div>${bar()}`,
  solo: () => `<section class="sheet"><h1>Quick match</h1><p>90 seconds. If it is level, the next goal wins.</p><ul class="list">${LEVELS.map((l, i) => card('lv' + i, l.name, l.note)).join('')}</ul>${sizes()}${back()}</section>`,
  duo: () => `<section class="sheet"><h1>Two players</h1><p>Gulls play left to right on ${moveName(DUO[0])}. Lanterns play right to left on the arrow keys.</p><ul class="list">${card('duo', 'Kick off')}</ul>${sizes()}${back()}</section>`,
  help: () => { const m = SOLO[opt.keys], [a, b] = DUO, k = c => `<kbd>${keyName(c)}</kbd>`, r = [['Pass', 'Press', 'pass', 'A'], ['Through ball', 'Slide tackle', 'through', 'Y'], ['Shoot (hold)', 'Poke', 'shoot', 'B'], ['Lob', 'Switch player', 'lob', 'X'], ['Dash (hold)', 'Dash', 'dash', 'RB'], ['Send a run', 'Switch player', 'swap', 'LB']]; return `<section class="sheet wide"><h1>Controls</h1><table><tr><th>With the ball<th>Without it<th>Solo<th>Player 1<th>Player 2<th>Gamepad</tr><tr><td>Move<td>Move<td><kbd>${moveName(m)}</kbd><td><kbd>WASD</kbd><td><kbd>Arrows</kbd><td>Stick</tr>${r.map(x => `<tr><td>${x[0]}<td>${x[1]}<td>${k(m[x[2]])}<td>${k(a[x[2]])}<td>${k(b[x[2]])}<td>${x[3]}</tr>`).join('')}</table><p>Let go of a shot in the gold for the best accuracy. When a lob is dropping, tap shoot to volley it.</p><ul class="list">${card('keys', opt.keys ? 'Solo: move with WASD' : 'Solo: move with the arrow keys', 'Press to swap')}</ul>${back()}</section>`; },
  pause: () => `<section class="sheet"><h1>Paused</h1><ul class="list">${card('resume', 'Resume')}${card('again', lesson ? 'Restart lesson' : 'Restart')}${lesson ? card('skip', 'Skip lesson') : ''}${card('help', 'Controls')}${card('quit', 'Quit to menu')}</ul></section>${bar()}`,
  result: () => { const [a, b] = sim.score, [x, y] = sim.stats, w = a > b; return `<section class="sheet"><h1>${mode === 'duo' ? (w ? 'Gulls win' : 'Lanterns win') : w ? 'You win!' : 'They win this one'}</h1><div class="final"><span>${a}</span><span>${b}</span></div><table><tr><th><th>Gulls<th>Lanterns</tr><tr><td>Shots<td>${x.shots}<td>${y.shots}</tr><tr><td>Passes<td>${x.passes}<td>${y.passes}</tr><tr><td>Tackles won<td>${x.steals}<td>${y.steals}</tr></table><ul class="list" style="margin-top:14px">${card('again', 'Play again')}${card('quit', 'Back to menu')}</ul></section>`; },
  trained: () => `<section class="sheet"><h1>All nine done</h1><p>You know every move. Go and use them.</p><ul class="list">${card('lv0', 'Play a match', LEVELS[0].name)}${card('quit', 'Back to menu')}</ul></section>`,
};
const bar = () => `<div class="bar"><button data-k="KeyN"><kbd>N</kbd>${opt.night ? 'Night' : 'Day'}</button><button data-k="KeyV"><kbd>V</kbd>${['Side', 'High', 'Behind'][opt.cam]} camera</button><button data-k="KeyM"><kbd>M</kbd>Sound ${opt.mute ? 'off' : 'on'}</button></div>`;
const sizes = () => `<div class="row">${[2, 3, 4].map(n => `<button class="opt ${opt.size === n ? 'on' : ''}" data-s="${n}" aria-pressed="${opt.size === n}"><b>${n} v ${n}</b></button>`).join('')}</div>`, back = () => `<ul class="list" style="margin-top:12px">${card('back', 'Back')}</ul>`;
let from = 'title'; function show(s, keep) { screen = s; if (s === 'title' && mode !== 'demo') demo(); $('ui').innerHTML = s ? screens[s]() : ''; items = [...$('ui').querySelectorAll('[data-a]')]; focus(keep ? Math.min(sel, items.length - 1) : s === 'solo' ? opt.level : 0); held.clear(); tapped.clear(); }
function focus(i) { sel = i; items.forEach((e, k) => e.classList.toggle('on', k === i)); }
function act(a) {
  snd.unlock(); sfx.ok(); if (a === 'solo?') return show('solo'); if (a === 'duo?') return show('duo'); if (/^lv/.test(a)) { opt.level = +a[2]; save(); return start('solo'); } if (a === 'help') { from = screen; return show('help'); } if (a === 'back') return show(screen === 'help' ? from : 'title'); if (a === 'keys') { opt.keys ^= 1; save(); return show('help', true); }
  if (a === 'resume') { paused = false; return show(null); } if (a === 'again') { paused = false; return lesson ? startLesson(lesson.i) : start(mode); } if (a === 'skip') { paused = false; if (lesson.i + 1 < LESSONS.length) return startLesson(lesson.i + 1); lesson = null; return show('trained'); } if (a === 'quit') { paused = false; return show('title'); } start(a);
}
function toggle(c) { if (c === 'KeyN') { opt.night = !opt.night; world.setNight(opt.night); } else if (c === 'KeyM') { opt.mute = !opt.mute; snd.mute(opt.mute); } else if (c === 'KeyV') { opt.cam = (opt.cam + 1) % 3; if (mode !== 'demo') say(['Side', 'High', 'Behind'][opt.cam] + ' camera', 0.8, true); } else return false; save(); if (screen) show(screen, true); return true; }
const pause = () => { if (mode !== 'demo' && !screen && sim.state !== 'over') { paused = true; show('pause'); } };
$('ui').addEventListener('click', e => { const t = e.target.closest('button'); if (!t) return; if (t.dataset.a) act(t.dataset.a); if (t.dataset.k) toggle(t.dataset.k); if (t.dataset.s) { opt.size = +t.dataset.s; save(); sfx.move(); show(screen, true); } }); $('ui').addEventListener('pointerover', e => { const i = items.indexOf(e.target.closest('[data-a]')); if (i >= 0) focus(i); }); $('ui').addEventListener('focusin', e => { const i = items.indexOf(e.target); if (i >= 0) focus(i); });
$('rep').addEventListener('click', () => replay && endReplay());
addEventListener('keydown', e => {
  const c = e.code; if (e.ctrlKey || e.metaKey || e.altKey) return; if (/^Arrow|Space|Slash/.test(c)) e.preventDefault(); if (e.repeat && !screen) return; const used = !screen && Object.values(map(0)).concat(mode === 'duo' ? Object.values(map(1)) : []).includes(c); if (!used && !e.repeat && toggle(c)) return;
  if (screen) { const n = items.length, row = [...$('ui').querySelectorAll('[data-s]')]; if (c === 'ArrowDown' || c === 'KeyS') { focus((sel + 1) % n); sfx.move(); } else if (c === 'ArrowUp' || c === 'KeyW') { focus((sel + n - 1) % n); sfx.move(); } else if (row.length && (c === 'ArrowLeft' || c === 'ArrowRight')) { opt.size = clamp(opt.size + (c === 'ArrowRight' ? 1 : -1), 2, 4); save(); sfx.move(); show(screen, true); } else if (c === 'Enter' || c === 'Space') { if (!e.repeat && !document.activeElement?.dataset?.s && !document.activeElement?.dataset?.k) { e.preventDefault(); act(items[sel].dataset.a); } } else if (c === 'Escape') { if (screen === 'pause') act('resume'); else if (screen !== 'title') act(screen === 'result' || screen === 'trained' ? 'quit' : 'back'); } return; }
  if (c === 'Escape') return pause(); if (replay) { if (c === 'Enter' || c === 'Space') endReplay(); return; } held.add(c); tapped.add(c);
});
addEventListener('keyup', e => held.delete(e.code)); addEventListener('blur', () => { held.clear(); if (mode === 'solo' || mode === 'duo') pause(); });
const size = () => { R.setPixelRatio(Math.min(devicePixelRatio, 2)); R.setSize(innerWidth, innerHeight, false); cam.aspect = innerWidth / innerHeight; cam.updateProjectionMatrix(); }; addEventListener('resize', size);
let t0 = 0; function loop(t) { requestAnimationFrame(loop); const dt = Math.min(0.1, (t - t0) / 1000 || 0.016); t0 = t; if (!paused) { acc += dt; let n = 0; while (acc >= 1 / 60 && n++ < 6) { tick(); acc -= 1 / 60; } if (n > 6) acc = 0; } const pads = navigator.getGamepads?.()[0]; if (pads) { const B = k => !!pads.buttons[k]?.pressed, hit = k => B(k) && !padPrev[k]; if (screen) { if (hit(13)) focus((sel + 1) % items.length); if (hit(12)) focus((sel + items.length - 1) % items.length); if (hit(0)) act(items[sel].dataset.a); } else if (hit(9)) pause(); else if (replay && hit(0)) endReplay(); padPrev = pads.buttons.map(b => b.pressed); } frame(dt); }
document.fonts.load('40px "Lilita One"').finally(() => { world = new World(scene); world.setNight(opt.night, true); snd.mute(opt.mute); size(); show('title'); demo(); requestAnimationFrame(loop); });
window.__hk = { get sim() { return sim; }, get screen() { return screen; }, get lesson() { return lesson; }, get replay() { return !!replay; }, info: () => R.info.render };
