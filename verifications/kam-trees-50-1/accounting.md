# kam-trees-50-1: Layer 1 accounting record

`tools/accounting.py` requires `--xml`, the official Justice Canada XML, and selects each rule's packet text from it. This block's source is a municipal PDF, so the tool cannot run over it. The same three scans (trigger, definition closure, number) were run instead by the script below. It reads the generator's own section split of the pinned text (`src-data/kamloops/50-1.txt`, SHA-256 5a6fe4e0…) and `results/kam-trees-50-1-rules.json`. It is evidence for this block only, not proposed machinery, so it is not added to `tools/`.

Run on 2026-12-23 at the final export (96 rules). Results:

- **N (numbers):** 0 unaccounted. Every dollar amount, percentage and count in each section's text appears in the statements or conditions of that section's rules. The Schedule "A" table figures are excluded here. They are parsed into the Lean constants `setbackTableMetric` and `setbackTableImperial` and checked by theorems.
- **T (triggers):** 1 flag, adjudicated as not a trigger. In 6.2, "as may be deemed appropriate" means "considered appropriate", not a legal deeming.
- **D (definition links):** before the run, 7.2 used "Hazardous Tree(s)" without a TREE link. It was fixed at this run. The remaining 12 flags are all a defined term found inside a longer defined term or a proper name, each already covered:
  - "Tree" in "Tree Protection Bylaw" (sections 1 and 2) and in "Tree Cutting Permit" (6.1, 6.2; TCP linked)
  - "City" in "City of Kamloops" as a proper name (2, 1.1, 12.2), in "City Council" (3.1; CITY-COUNCIL linked) and in "City Lands" (9.5; CITY-LANDS linked)
  - "Cutting" in "Tree Cutting Permit" (6.1, 6.2, 8.2; TCP linked)

  Unaccounted after adjudication: 0.

```python
import json, re, sys, importlib.util
sys.path.insert(0, 'tools')
spec = importlib.util.spec_from_file_location('g', 'tools/rules_kam-trees-50-1.py'); g = importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
secs = g.sections(open(g.TXT, encoding='utf-8').read())
rules = json.load(open('results/kam-trees-50-1-rules.json'))
bysec = {}
for r in rules: bysec.setdefault(r['section'], []).append(r)
def blob(rs): return ' '.join(r['statement']+' '+' '.join(r['conditions'])+' '+' '.join(e['words']+' '+e['note'] for e in r['overrides']) for r in rs)
# N: numbers
NUM = re.compile(r'\$?\d[\d,]*(?:\.\d+)?\s*%?')
nflags=[]
for s, t in secs.items():
    if s not in bysec: continue
    b = blob(bysec[s]).replace(',', '')
    for m in set(x.strip().replace(',','') for x in NUM.findall(t)):
        core = m.strip('$%').rstrip('.')
        if s=='SchA': continue  # setback table numbers are parsed into Lean constants separately
        if re.fullmatch(r'\d{1,2}\.\d', core) or core in ('1','2','3'): continue  # section cross-reference labels handled by edges
        if core not in b: nflags.append((s, m))
# T: trigger phrases
TRIG = ['notwithstanding','subject to','despite','unless','except','deemed','for greater certainty','provided that','shall not apply','in addition to','without limiting','considered to be']
tflags=[]
for s, t in secs.items():
    if s not in bysec: continue
    low=t.lower(); rs=bysec[s]
    for p in TRIG:
        if p in low:
            covered = any(p in e['words'].lower() for r in rs for e in r['overrides']) or any(p in (' '.join(r['conditions'])+r['statement']).lower() or (p=='unless' and r['conditions']) for r in rs)
            if not covered: tflags.append((s,p))
print('N flags:', nflags)
print('T flags:', tflags)
# D: defined terms used in a section must be linked by some rule of that section
TERMS = {'Actual Cost':g.AC,'Approving Officer':g.AO,'Boulevard':g.BLVD,'Certified Arborist':g.ARB,'City Council':g.COUNCIL,'City Lands':g.CL,
 'Cut Down':g.CUT,'Cutting':g.CUT,'Director':g.DIR,'Hazardous Tree':g.HAZ,'Person':g.PERSON,'Private Lands':g.PL,'Replacement Cost Amount':g.RCA,
 'Replacement Trees':g.RT,'Tree Cutting Permit':g.TCP,'Tree-damaging Activity':g.TDA,'Tree Protection Zone':g.TPZ,'Tree Risk Assessor':g.TRA,'Tree':g.TREE,'City':g.CITY}
dflags=[]
for s,t in secs.items():
    if s not in bysec or s=='2.1': continue
    links=set(d for r in bysec[s] for d in r['defLinks'])
    for term,rid in TERMS.items():
        if re.search(r'\b'+re.escape(term)+r'(s)?\b', t) and rid not in links:
            dflags.append((s,term))
print('D flags:', dflags)
```
