// Broadcast-style scoreboard, fielding radar and bowling dials. Reads the engine, never changes it.
import { TEAMS, FIELDS, R, END, OKAY } from './sim.js';
const $ = id => document.getElementById(id), last = {}, set = (id, t) => { if (last[id] !== t) { last[id] = t; $(id).textContent = t; } }, html = (id, t) => { if (last[id] !== t) { last[id] = t; $(id).innerHTML = t; } };
export const overs = b => `${b / 6 | 0}.${b % 6}`;
export const crest = t => t === 0
  ? '<svg viewBox="0 0 64 64" aria-hidden="true"><path d="M32 3l25 8v22c0 15-11 24-25 28C18 57 7 48 7 33V11z" fill="#2a63d6" stroke="#fff4dc" stroke-width="4"/><path d="M12 31q11-13 20 2 9-15 20-2-10-4-15 4l-5 9-5-9q-5-8-15-4z" fill="#fff4dc"/><path d="M32 40l6 3-6 3z" fill="#ffc22e"/></svg>'
  : '<svg viewBox="0 0 64 64" aria-hidden="true"><path d="M32 3l25 8v22c0 15-11 24-25 28C18 57 7 48 7 33V11z" fill="#4a2f7a" stroke="#fff4dc" stroke-width="4"/><path d="M24 20h16l4 20a12 9 0 0 1-24 0z" fill="#f39a1d" stroke="#fff4dc" stroke-width="3"/><path d="M32 24q7 9 0 17-7-8 0-17z" fill="#fff4dc"/><path d="M26 20q6-11 12 0" fill="none" stroke="#fff4dc" stroke-width="3"/></svg>';
export function scoreboard(sim, speed) {
  const n = sim.inn, bt = TEAMS[sim.bat], s = n.cards[n.s], o = n.cards[n.ns], b = sim.bowlerCard, net = sim.net;
  if (last.bat !== sim.bat) { last.bat = sim.bat; $('crestA').innerHTML = crest(sim.bat); $('crestB').innerHTML = crest(sim.bowl); $('score').dataset.bat = sim.bat; }
  html('bat1', `<i>▸</i>${s.name}<b>${s.r}</b><small>${s.b}</small>`); html('bat2', `<i></i>${o.name}<b>${o.r}</b><small>${o.b}</small>`);
  set('total', net ? 'Nets' : `${bt.short} ${n.runs}/${n.wkts}`); set('ovs', net ? `${n.balls} ball${n.balls === 1 ? "" : "s"}` : `${overs(n.balls)} overs`);
  const left = sim.overs * 6 - n.balls, need = sim.target - n.runs; set('rate', net ? '' : sim.target ? (need > 0 ? `Need ${need} from ${left}` : 'Target reached') : n.balls ? `Run rate ${(n.runs / n.balls * 6).toFixed(1)}` : `${sim.overs} overs a side`);
  html('bowl1', `${b.name}<b>${b.w}-${b.runs}</b><small>${overs(b.balls)}</small>`); set('speed', speed ? `Delivery speed ${speed.toFixed(1)} km/h` : b.kind === 'spin' ? 'Slow bowler' : 'Fast bowler');
  const log = n.log.slice(-9); html('this', '<span>This over</span>' + log.concat(Array(Math.max(0, 6 - log.length)).fill('')).map(x => `<i class="${x === 'W' ? 'w' : x === '4' || x === '6' ? 'x' + x : ''}">${x === '0' ? '•' : x}</i>`).join(''));
}
let tick = 0;
export function radar(sim, wedge) {
  if (tick++ % 3) return; const c = $('radar'), g = c.getContext('2d'), W = 300, r = 138, k = r / R, up = sim.view > 0 ? -1 : 1, X = (x, z) => W / 2 + z * up * k, Y = x => W / 2 - x * up * k; g.clearRect(0, 0, W, W);
  g.fillStyle = '#16233f'; g.beginPath(); g.arc(W / 2, W / 2, 148, 0, 7); g.fill(); g.fillStyle = '#4c9a4a'; g.beginPath(); g.arc(W / 2, W / 2, r, 0, 7); g.fill(); g.save(); g.clip(); g.fillStyle = '#5cab54'; for (let i = 0; i < 7; i++) g.fillRect(i * 44, 0, 22, W); g.restore(); g.strokeStyle = '#fff4dc88'; g.setLineDash([6, 6]); g.lineWidth = 2; g.beginPath(); g.ellipse(W / 2, W / 2, 27 * k, 33 * k, 0, 0, 7); g.stroke(); g.setLineDash([]);
  if (wedge) { const cx = X(8.4, 0), cy = Y(8.4), th = Math.atan2(Math.cos(wedge.ang) * up, Math.sin(wedge.ang) * up); g.save(); g.beginPath(); g.arc(W / 2, W / 2, r, 0, 7); g.clip(); g.fillStyle = wedge.auto ? '#ffc22e55' : '#ffc22ecc'; g.beginPath(); g.moveTo(cx, cy); g.arc(cx, cy, 300, th - 0.24, th + 0.24); g.fill(); g.restore(); }
  g.fillStyle = '#ecd59c'; g.fillRect(W / 2 - 5, W / 2 - END * k - 2, 10, END * 2 * k + 4);
  const dot = (x, z, q, col, ring) => { g.beginPath(); g.arc(X(x, z), Y(x), q, 0, 7); g.fillStyle = col; g.fill(); g.lineWidth = 2.5; g.strokeStyle = ring; g.stroke(); }; for (const f of sim.fielders) dot(f.x, f.z, 6.5, sim.bowl ? '#f39a1d' : '#4d86ff', '#16233f'); for (const b of sim.batters) dot(b.x, b.z, 5, '#fff4dc', '#16233f'); const b = sim.ball; if (b.held == null) dot(b.x, b.z, 5, '#ff3b2a', '#fff');
}
const DIAL = { cur: '' };
export function bowling(sim, on) { // aftertouch dial and release timing bar
  $('dials').hidden = !on; if (!on) return; const g = $('dial').getContext('2d'), c = sim.curl; g.clearRect(0, 0, 160, 160); g.lineWidth = 6; g.fillStyle = '#16233fdd'; g.strokeStyle = '#fff4dc'; g.beginPath(); g.arc(80, 80, 70, 0, 7); g.fill(); g.stroke(); g.strokeStyle = '#fff4dc55'; g.lineWidth = 2; g.beginPath(); g.moveTo(80, 18); g.lineTo(80, 142); g.moveTo(18, 80); g.lineTo(142, 80); g.stroke();
  const x = 80 + c * sim.view * -52; g.strokeStyle = '#ffc22e'; g.lineWidth = 7; g.lineCap = 'round'; g.beginPath(); g.moveTo(80, 130); g.quadraticCurveTo(80, 80, x, 40); g.stroke(); g.fillStyle = '#ffc22e'; g.beginPath(); g.arc(x, 40, 11, 0, 7); g.fill();
  const [a, b] = sim.green(), key = a + ''; if (DIAL.cur !== key) { DIAL.cur = key; const p = v => (v * 100).toFixed(1) + '%'; $('timing').style.background = `linear-gradient(0deg,#e23b2e 0 ${p(OKAY)},#ffc22e ${p(OKAY)} ${p(a)},#2fc46a ${p(a)} ${p(b)},#e23b2e ${p(b)})`; } const m = sim.rel ?? sim.meter; $('needle').style.bottom = `${Math.min(1, sim.state === 'runup' || sim.state === 'ball' ? m : 0) * 100}%`; $('timing').classList.toggle('good', sim.rel != null && sim.rel >= a && sim.rel <= b);
}
export const fieldName = sim => FIELDS[sim.field].name;
