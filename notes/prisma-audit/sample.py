"""Draw the random sample and fetch the flow diagrams. Usage: sample.py OUTDIR N
Sources: Europe PMC search API (frame), pmc-oa-opendata on AWS (articles)."""
import csv, json, random, re, sys, urllib.parse, urllib.request as U, datetime
import xml.etree.ElementTree as ET
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
out = Path(sys.argv[1]); N = int(sys.argv[2]); (out/"img").mkdir(parents=True, exist_ok=True)
Q = ('TITLE:"systematic review" AND OPEN_ACCESS:y AND IN_EPMC:y AND LICENSE:"cc by" '
     'AND PUB_YEAR:2025 AND SRC:MED')
S3 = "https://pmc-oa-opendata.s3.amazonaws.com/"
def get(u, tries=3):
    for i in range(tries):
        try: return U.urlopen(U.Request(u, headers={"User-Agent": "prisma-audit"}), timeout=40).read()
        except Exception as e: err = e
    raise err
frame = out/"frame.csv"
if not frame.exists():
    ids, cur, hits = set(), "*", None
    while True:
        d = json.loads(get("https://www.ebi.ac.uk/europepmc/webservices/rest/search?" + urllib.parse.urlencode(
            dict(query=Q, format="json", pageSize=1000, resultType="idlist", cursorMark=cur))))
        hits = d["hitCount"]; r = d["resultList"]["result"]
        ids |= {x["pmcid"] for x in r if x.get("pmcid")}
        if not r or d.get("nextCursorMark", cur) == cur: break
        cur = d["nextCursorMark"]
    frame.write_text("pmcid\n" + "\n".join(sorted(ids)) + "\n")
    (out/"frame.json").write_text(json.dumps(dict(query=Q, date=str(datetime.date.today()), hits=hits, ids=len(ids))))
ids = frame.read_text().split()[1:]
random.Random(20261223).shuffle(ids)
X = "{http://www.w3.org/1999/xlink}href"
txt = lambda e: re.sub(r"\s+", " ", "".join(e.itertext())).strip() if e is not None else ""
def one(a):
    i, p = a
    row = dict(order=i+1, pmcid=p, doi="", title="", type="", fig="", caption="", image="", note="")
    try:
        keys = re.findall(r"<Key>(.*?)</Key>", get(S3 + f"?list-type=2&prefix={p}.").decode())
        xmls = sorted((k for k in keys if k.endswith(".xml")), key=lambda k: int(re.search(r"\.(\d+)/", k)[1]))
        if not xmls: row["note"] = "no xml"; return row
        k = xmls[-1]; base = k.rsplit("/", 1)[0]; t = ET.fromstring(get(S3 + k))
        row["type"] = t.get("article-type", ""); row["title"] = txt(t.find(".//article-meta//article-title"))
        row["doi"] = next((txt(e) for e in t.iter("article-id") if e.get("pub-id-type") == "doi"), "")
        figs = [(txt(f.find("label")), txt(f.find("caption")), [g.get(X) for g in f.iter("graphic")]) for f in t.iter("fig")]
        def score(f):
            c = (f[0]+" "+f[1]).lower()
            return 3*("prisma" in c) + 2*bool(re.search(r"flow ?-?(chart|diagram)|flow of", c)) + bool(re.search(r"selection|screening|search", c))
        best = max(figs, key=score, default=None)
        if not best or score(best) < 1: row["note"] = "no flow figure found; figures: " + " | ".join(f[0]+" "+f[1][:60] for f in figs)[:400]; return row
        row["fig"], row["caption"] = best[0], best[1]
        for g in best[2][:1]:
            m = [k for k in keys if k.startswith(base) and Path(k).stem == Path(g).stem and k.lower().endswith((".jpg",".png",".gif",".jpeg",".tif"))] if g else []
            if not m: row["note"] = f"image missing: {g}"; continue
            f = out/"img"/f"{i+1:03d}_{p}{Path(m[0]).suffix}"; f.write_bytes(get(S3 + urllib.parse.quote(m[0]))); row["image"] = f.name
    except Exception as e: row["note"] = f"error {type(e).__name__}: {e}"
    return row
with ThreadPoolExecutor(6) as ex: rows = list(ex.map(one, enumerate(ids[:N])))
with open(out/"sample.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, rows[0].keys()); w.writeheader(); w.writerows(rows)
print((out/"frame.json").read_text())
for r in rows: print(r["order"], r["pmcid"], r["type"], "|", r["title"][:75], "|", r["fig"], r["caption"][:50], "|", r["image"][-4:], r["note"][:230])
