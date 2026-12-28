// All sound is synthesised, so there are no audio files.
let ac, out, crowd, muted = false; const now = () => ac.currentTime;
export function unlock() {
  if (ac) { ac.resume(); return; } const A = window.AudioContext || window.webkitAudioContext; if (!A) return; ac = new A(); out = ac.createGain(); out.gain.value = muted ? 0 : 0.7; out.connect(ac.destination);
  const src = ac.createBufferSource(), f = ac.createBiquadFilter(), f2 = ac.createBiquadFilter(); src.buffer = noise(3); src.loop = true; f.type = 'bandpass'; f.frequency.value = 620; f.Q.value = 0.6; f2.type = 'lowpass'; f2.frequency.value = 1500; crowd = ac.createGain(); crowd.gain.value = 0.035; src.connect(f).connect(f2).connect(crowd).connect(out); src.start();
}
function noise(s) { const b = ac.createBuffer(1, ac.sampleRate * s, ac.sampleRate), d = b.getChannelData(0); for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1; return b; }
export function mute(m) { muted = m; if (out) out.gain.setTargetAtTime(m ? 0 : 0.7, now(), 0.02); }
function tone(f0, f1, len, vol, type = 'sine', at = 0) { if (!ac) return; const o = ac.createOscillator(), g = ac.createGain(), t = now() + at; o.type = type; o.frequency.setValueAtTime(f0, t); o.frequency.exponentialRampToValueAtTime(f1, t + len); g.gain.setValueAtTime(0.0001, t); g.gain.exponentialRampToValueAtTime(vol, t + 0.006); g.gain.exponentialRampToValueAtTime(0.0001, t + len); o.connect(g).connect(out); o.start(t); o.stop(t + len + 0.02); }
function hiss(freq, len, vol, q = 1) { if (!ac) return; const s = ac.createBufferSource(), f = ac.createBiquadFilter(), g = ac.createGain(), t = now(); s.buffer = noise(len); f.type = 'bandpass'; f.frequency.value = freq; f.Q.value = q; g.gain.setValueAtTime(vol, t); g.gain.exponentialRampToValueAtTime(0.0001, t + len); s.connect(f).connect(g).connect(out); s.start(); }
export function cheer(v, len) { if (!ac) return; const g = crowd.gain, t = now(); g.cancelScheduledValues(t); g.setTargetAtTime(v, t, 0.08); g.setTargetAtTime(0.035, t + len, 0.8); }
const whistle = (len, at = 0) => { tone(2350, 2300, len, 0.12, 'square', at); tone(2420, 2380, len, 0.08, 'sine', at); };
export const sfx = {
  kick: p => { tone(170 + p * 60, 55, 0.13, 0.35 + p * 0.4); hiss(1800, 0.05, 0.15 + p * 0.2); }, bounce: v => tone(130, 60, 0.09, Math.min(0.35, v * 0.04)), wall: v => { tone(210, 90, 0.1, Math.min(0.35, v * 0.05), 'triangle'); hiss(700, 0.08, 0.12); },
  post: () => { tone(880, 860, 0.5, 0.3, 'triangle'); tone(1320, 1300, 0.35, 0.15); cheer(0.16, 0.5); }, steal: () => { hiss(900, 0.12, 0.3); tone(240, 120, 0.1, 0.3, 'triangle'); }, slide: () => hiss(1400, 0.35, 0.22, 0.7), save: () => { hiss(500, 0.12, 0.5); cheer(0.17, 0.7); },
  goal: () => { hiss(3200, 0.4, 0.2, 0.6); cheer(0.42, 2.4); [523, 659, 784, 1047].forEach((f, i) => tone(f, f, 0.24, 0.16, 'triangle', 0.1 + i * 0.1)); }, concede: () => { hiss(3200, 0.4, 0.2, 0.6); cheer(0.2, 1); tone(330, 220, 0.5, 0.15, 'triangle'); },
  whistle: () => whistle(0.28), over: () => { whistle(0.2); whistle(0.2, 0.3); whistle(0.6, 0.6); cheer(0.3, 2); }, move: () => tone(520, 560, 0.05, 0.1, 'triangle'), ok: () => { tone(620, 640, 0.07, 0.14, 'triangle'); tone(930, 940, 0.1, 0.12, 'triangle', 0.06); }, star: () => [784, 988, 1319].forEach((f, i) => tone(f, f, 0.2, 0.16, 'triangle', i * 0.08)),
};
