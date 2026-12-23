// Run Schematex on the paper's examples. Usage: node schematex.mjs OUTDIR (from a folder with schematex 1.1.9 installed)
import {writeFileSync, readFileSync} from 'fs'; import {createRequire} from 'module';
const S = await import(createRequire(process.cwd() + '/x.js').resolve('schematex').replace(/^([A-Z]):\\/, 'file:///$1:/').replace(/\\/g, '/'));
const lib = S.render ? S : S.default, out = process.argv[2];
const one = (o) => `prisma
mode: ${o.other ? '2020-dual' : '2020-single'}
identification:
  databases:
    n: ${o.n}
${o.src ? '    sources: ' + o.src + '\n' : ''}    duplicates-removed: ${o.dup}
${o.other ? '  other:\n    n: ' + o.other + '\n' : ''}screening:
  records-screened: ${o.scr}
  excluded:
    n: ${o.exc}
${o.sought !== undefined ? `  reports-sought: ${o.sought}\n  reports-not-retrieved: ${o.notr}\n` : ''}eligibility:
  full-text-assessed: ${o.ft}
  excluded:
    n: ${o.ftx}
${o.why ? '    reasons: ' + o.why + '\n' : ''}included:
  studies: ${o.st}
${o.rep ? `  reports: ${o.rep}\n` : ''}`;
const why = 'Not intervention=48, Not outcomes=19, Not study design=36, Not population=68, Year=18, Unavailable=3';
const T = {
 '1. Two streams joining after screening': {n:6587,dup:990,other:60,scr:5597,exc:5454,ft:203,ftx:192,why,st:11},
 '1b. Same, other sources left out of the counts': {n:6587,dup:990,scr:5597,exc:5454,ft:143,ftx:132,st:11},
 '2. One typing error (5,445 for 5,454), on 1b': {n:6587,dup:990,scr:5597,exc:5445,ft:143,ftx:132,st:11},
 '2b. Reasons do not add up (published diagram 40)': {n:4499,dup:783,scr:3716,exc:3565,sought:151,notr:1,ft:150,ftx:79,why:'Intervention=7, Outcome=27, Design=5, Population=37, Type=1',st:72},
 '2c. Sought does not follow (published diagram 37)': {n:10400,dup:10103,scr:297,exc:229,sought:67,notr:13,ft:54,ftx:10,st:44},
 '5. Reports become studies (28 reports, 27 studies)': {n:6535,dup:19,scr:6516,exc:6454,sought:62,notr:0,ft:62,ftx:34,st:27},
 '5b. Same, with reports: 28 stated': {n:6535,dup:19,scr:6516,exc:6454,sought:62,notr:0,ft:62,ftx:34,st:27,rep:28}};
console.log('schematex', JSON.parse(readFileSync('node_modules/schematex/package.json')).version);
for (const [k, o] of Object.entries(T)) {
  console.log('\n##', k);
  try { const svg = lib.render(one(o)); writeFileSync(`${out}/schematex-${k.split('.')[0]}.svg`, svg);
    const pick = t => (svg.match(new RegExp(`<${t}[^>]*>([\\s\\S]*?)</${t}>`)) || [])[1];
    console.log('title:', pick('title')); console.log('desc:', pick('desc')); console.log('role/aria:', (svg.match(/<svg[^>]*>/)[0].match(/(role|aria-[a-z]+)="[^"]*"/g) || []).join(' '));
  } catch (e) { console.log('ERROR:', e.message) } }
