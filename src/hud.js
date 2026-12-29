// Broadcast-style scoreboard, fielding radar and bowling dials. Reads the engine, never changes it.
import { TEAMS, FIELDS, R, END, OKAY } from './sim.js';
const $ = id => document.getElementById(id), last = {}, set = (id, t) => { if (last[id] !== t) { last[id] = t; $(id).textContent = t; } }, html = (id, t) => { if (last[id] !== t) { last[id] = t; $(id).innerHTML = t; } };
export const overs = b => `${b / 6 | 0}.${b % 6}`;
export const crest = t => TEAMS[t].crest;
export const flip = v => [...String(v)].map(c => `<s>${c}</s>`).join(''); // calendar-style number cards
export function scoreboard(sim, speed) {
  const n = sim.inn, bt = TEAMS[sim.bat], s = n.cards[n.s], o = n.cards[n.ns], b = sim.bowlerCard, net = sim.net;
  const pair = bt.name + TEAMS[sim.bowl].name; if (last.bat !== pair) { last.bat = pair; $('crestA').innerHTML = crest(sim.bat); $('crestB').innerHTML = crest(sim.bowl); $('score').style.setProperty('--a', TEAMS[sim.bat].css); $('score').style.setProperty('--b', TEAMS[sim.bowl].css); }
  html('bat1', `<i>▸</i>${s.name}<b>${s.r}</b><small>${s.b}</small>`); html('bat2', `<i></i>${o.name}<b>${o.r}</b><small>${o.b}</small>`);
  html('total', net ? '<em>Nets</em>' : `<em>${bt.short}</em>${flip(n.runs)}<u>/</u>${flip(n.wkts)}`); set('ovs', net ? `${n.balls} ball${n.balls === 1 ? "" : "s"}` : `${overs(n.balls)} overs`);
  const left = sim.overs * 6 - n.balls, need = sim.target - n.runs; set('rate', net ? '' : sim.target ? (need > 0 ? `Need ${need} from ${left}` : 'Target reached') : n.balls ? `Run rate ${(n.runs / n.balls * 6).toFixed(1)}` : `${sim.overs} overs a side`);
  html('bowl1', `${b.name}<b>${b.w}-${b.runs}</b><small>${overs(b.balls)}</small>`); set('speed', speed ? `Delivery speed ${speed.toFixed(1)} km/h` : b.kind === 'spin' ? 'Slow bowler' : 'Fast bowler');
  const log = n.log.slice(-9); html('this', '<span>This over</span>' + log.concat(Array(Math.max(0, 6 - log.length)).fill('')).map(x => `<i class="${x === 'W' ? 'w' : x === '4' || x === '6' ? 'x' + x : ''}">${x === '0' ? '•' : x}</i>`).join(''));
}
let tick = 0;
export function radar(sim, wedge) {
  if (tick++ % 3) return; const c = $('radar'), g = c.getContext('2d'), W = 300, r = 138, k = r / R, up = sim.view > 0 ? -1 : 1, X = (x, z) => W / 2 + z * up * k, Y = x => W / 2 - x * up * k; g.clearRect(0, 0, W, W);
  for (const [q, c2] of [[150, '#16233f'], [146, '#fffaf0'], [141.5, '#16233f']]) { g.fillStyle = c2; g.beginPath(); g.arc(W / 2, W / 2, q, 0, 7); g.fill(); } g.fillStyle = '#5f9630'; g.beginPath(); g.arc(W / 2, W / 2, r, 0, 7); g.fill(); g.save(); g.clip(); g.fillStyle = '#76a83a'; for (let i = 0; i < 7; i++) g.fillRect(i * 48 - 8, 0, 24, W); g.restore(); g.strokeStyle = '#fff4dc88'; g.setLineDash([6, 6]); g.lineWidth = 2; g.beginPath(); g.ellipse(W / 2, W / 2, 27 * k, 33 * k, 0, 0, 7); g.stroke(); g.setLineDash([]);
  if (wedge) { const cx = X(8.4, 0), cy = Y(8.4), th = Math.atan2(Math.cos(wedge.ang) * up, Math.sin(wedge.ang) * up); g.save(); g.beginPath(); g.arc(W / 2, W / 2, r, 0, 7); g.clip(); g.fillStyle = wedge.auto ? '#ffc22e55' : '#ffc22ecc'; g.beginPath(); g.moveTo(cx, cy); g.arc(cx, cy, 300, th - 0.24, th + 0.24); g.fill(); g.restore(); }
  g.fillStyle = '#ecd59c'; g.fillRect(W / 2 - 5, W / 2 - END * k - 2, 10, END * 2 * k + 4);
  const dot = (x, z, q, col, ring) => { g.beginPath(); g.arc(X(x, z), Y(x), q, 0, 7); g.fillStyle = col; g.fill(); g.lineWidth = 2.5; g.strokeStyle = ring; g.stroke(); }; for (const f of sim.fielders) dot(f.x, f.z, 7, TEAMS[sim.bowl].css, '#16233f'); for (const b of sim.batters) dot(b.x, b.z, 5, '#fff4dc', '#16233f'); const b = sim.ball; if (b.held == null) dot(b.x, b.z, 5, '#ff3b2a', '#fff');
}
const DIAL = { cur: '' };
export function bowling(sim, on) { // aftertouch dial and release timing bar
  $('dials').hidden = !on; if (!on) return; const g = $('dial').getContext('2d'), c = sim.curl; g.clearRect(0, 0, 160, 160); g.lineWidth = 6; g.fillStyle = '#fff4dc'; g.strokeStyle = '#16233f'; g.lineWidth = 4; g.beginPath(); g.arc(80, 80, 77, 0, 7); g.fill(); g.stroke(); g.lineWidth = 3.5; g.beginPath(); g.arc(80, 80, 70, 0, 7); g.stroke(); g.strokeStyle = '#16233f44'; g.lineWidth = 2; g.beginPath(); g.moveTo(80, 18); g.lineTo(80, 142); g.moveTo(18, 80); g.lineTo(142, 80); g.stroke();
  const x = 80 + c * sim.view * -52; g.lineCap = 'round'; for (const [c2, w] of [['#5a4116', 15], ['#f7c02c', 10.5]]) { g.strokeStyle = g.fillStyle = c2; g.lineWidth = w; g.beginPath(); g.moveTo(80, 128); g.quadraticCurveTo(80, 80, x, 42); g.stroke(); g.beginPath(); g.arc(x, 42, 6 + w / 1.9, 0, 7); g.fill(); } g.fillStyle = '#ffe9a0'; g.beginPath(); g.arc(x - 3, 39, 4, 0, 7); g.fill();
  const [a, b] = sim.green(), key = a + ''; if (DIAL.cur !== key) { DIAL.cur = key; const p = v => (v * 100).toFixed(1) + '%'; $('timing').style.background = `linear-gradient(0deg,#f43c20 0 ${p(OKAY)},#fcc224 ${p(OKAY)} ${p(a)},#22b861 ${p(a)} ${p(b)},#d8362a ${p(b)})`; } const m = sim.rel ?? sim.meter; $('needle').style.bottom = `${Math.min(1, sim.state === 'runup' || sim.state === 'ball' ? m : 0) * 100}%`; $('timing').classList.toggle('good', sim.rel != null && sim.rel >= a && sim.rel <= b);
}
export const fieldName = sim => FIELDS[sim.field].name;
