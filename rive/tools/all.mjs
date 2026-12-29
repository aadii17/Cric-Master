// Rebuilds the Rive edition from the web edition, in the right order: node rive/tools/all.mjs [--ui]   (--ui: also record the menus again, about two minutes)
import { spawnSync, spawn } from 'child_process';
const run = (...a) => { const t = Date.now(), r = spawnSync('node', a, { stdio: ['ignore', 'pipe', 'inherit'], encoding: 'utf8', maxBuffer: 1 << 28 }); console.log(a.join(' '), ((Date.now() - t) / 1000).toFixed(0) + 's', r.stdout.trim().split('\n').at(-1).slice(0, 160)); if (r.status) process.exit(r.status); };
const part = k => new Promise(ok => spawn('node', ['rive/tools/ui.mjs', '' + k], { stdio: ['ignore', 'ignore', 'inherit'] }).on('exit', c => (c ? process.exit(c) : ok())));
run('build.mjs'); run('rive/tools/pack.mjs', '--data'); run('rive/tools/recode.mjs'); run('rive/tools/emit.mjs'); run('rive/tools/exp.mjs');
if (process.argv.includes('--ui')) { await Promise.all([part(1), part(2)]); await Promise.all([part(3), part(4)]); await Promise.all([part(5), part(6), part(7)]); run('rive/tools/ui.mjs'); }
