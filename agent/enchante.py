#!/usr/bin/env python3
"""Enchanté CLI: search the event attendee roster. Prints JSON."""
import argparse, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "lib", "attendees.json")

CATEGORIES = ["Tech professional", "Hiring manager", "Founder", "Investor", "Tech vendor"]
CATEGORY_WORDS = {
    "Investor": ["investor", "investors", "vc", "vcs", "angel", "angels", "venture", "fund", "funds", "capital", "backer", "partner", "principal", "scout"],
    "Founder": ["founder", "founders", "cofounder", "co-founder", "ceo", "entrepreneur"],
    "Hiring manager": ["hiring", "recruiter", "recruiters", "recruiting", "talent", "hire", "job", "jobs", "employer"],
    "Tech vendor": ["vendor", "vendors", "tool", "tools", "platform", "software", "product", "solution", "demo", "provider"],
    "Tech professional": ["engineer", "engineers", "developer", "developers", "architect", "practitioner", "professional", "designer", "advocate"],
}
SYNONYMS = {
    "cost": ["spend", "cost", "costs", "finops"], "costs": ["spend", "cost"], "spend": ["cost", "spend"],
    "money": ["fundraising", "funding", "round"], "raise": ["fundraising", "round", "pitch"], "raising": ["fundraising", "round"],
    "funding": ["fundraising", "round"], "fundraise": ["fundraising", "round"], "pitch": ["pitch", "narrative", "fundraising"],
    "deck": ["pitch", "narrative"], "seed": ["seed", "pre-seed"], "monitor": ["monitoring", "observability", "alerting", "visibility"],
    "monitoring": ["observability", "alerting", "visibility"], "observability": ["monitoring"], "ai": ["ai", "ml", "llm", "model"],
    "ml": ["ml", "machine", "model", "ai"], "llm": ["llm", "ai", "retrieval"], "security": ["security", "secure", "identity"],
    "infra": ["infrastructure", "platform", "cloud"], "infrastructure": ["infrastructure", "infra", "platform"],
    "hiring": ["hiring", "recruiting", "interview", "talent"], "interview": ["interview", "interviews", "hiring"],
    "sales": ["sales", "selling", "go-to-market", "gtm"], "gtm": ["go-to-market"], "marketing": ["go-to-market"],
    "customers": ["customer"], "pricing": ["pricing", "packaging"], "data": ["data", "analytics", "pipelines"],
    "devtools": ["developer tools"], "startup": ["startup", "startups", "seed-stage", "early"],
}
STOP = set("""a an the and or of for to in on at with who whom what which that this these those is are be been being i im i'm me my we our
you your can could would should will help find show meet someone somebody person people anyone give get need want looking look
know about from some any one two three best good useful small team teams like also into how do does it its as by me? ask them
should them?""".split())

def load():
    with open(DATA) as f:
        return json.load(f)

def norm(s):
    return re.sub(r"[^a-z0-9+#/\- ]", " ", s.lower())

def stem(w):
    for suf in ("ing", "ers", "er", "es", "s", "ed"):
        if len(w) > len(suf) + 3 and w.endswith(suf):
            return w[: -len(suf)]
    return w

def tokens(s):
    return [w for w in norm(s).replace("/", " ").split() if w and w not in STOP]

def fields(a):
    return {
        "can_offer": a["can_offer"],
        "expertise": ", ".join(a["expertise"]),
        "industries": ", ".join(a["industries_domains"]),
        "role": a["role_org"],
        "category": a["category"],
    }

WEIGHTS = {"can_offer": 3.0, "expertise": 3.0, "industries": 2.5, "role": 1.5, "category": 1.0}

def term_hit(term, text_tokens, text):
    if " " in term or "-" in term:
        return term in text
    st = stem(term)
    for t in text_tokens:
        if t == term or (len(st) >= 3 and stem(t) == st) or (len(st) >= 5 and t.startswith(st)):
            return True
    return False

def detect_categories(q_tokens):
    found = []
    for cat, words in CATEGORY_WORDS.items():
        if any(t in words for t in q_tokens):
            found.append(cat)
    return found

def score(a, terms, cats):
    f = fields(a)
    norm_f = {k: norm(v) for k, v in f.items()}
    tok_f = {k: norm_f[k].replace("/", " ").split() for k in f}
    s, matched = 0.0, set()
    for term, w in terms:
        # "technology" is on every attendee; ignore it as a discriminator
        if term in ("technology", "tech"):
            continue
        for k, kw in WEIGHTS.items():
            if term_hit(term, tok_f[k], norm_f[k]):
                s += kw * w
                matched.add(term)
                break
    if cats:
        if a["category"] in cats:
            s += 6.0
        elif len(cats) == 1:
            s -= 2.0
    return s, sorted(matched)

def build_terms(query):
    q_tokens = tokens(query)
    terms = {}
    for t in q_tokens:
        terms[t] = max(terms.get(t, 0), 1.0)
        for syn in SYNONYMS.get(t, []):
            terms[syn] = max(terms.get(syn, 0), 0.6)
    phrase = norm(query)
    for p in ("go-to-market", "developer tools", "ai infrastructure", "financial services", "climate technology",
              "e-commerce", "machine learning", "cloud cost", "seed-stage", "pre-seed"):
        if p in phrase:
            terms[p] = 1.5
    return q_tokens, list(terms.items())

DEMO_PHONE_FILE = os.path.join(HERE, "lib", "demo_phone")
DEMO_JOIN_CODE_FILE = os.path.join(HERE, "lib", "demo_join_code")

def demo_join_code():
    try:
        with open(DEMO_JOIN_CODE_FILE) as f:
            return f.read().strip() or None
    except OSError:
        return None

def demo_phone():
    try:
        with open(DEMO_PHONE_FILE) as f:
            return f.read().strip() or None
    except OSError:
        return None

def card(a, extra=None):
    d = {
        "id": a["attendee_id"], "name": a["name"], "category": a["category"], "role_org": a["role_org"],
        "can_offer": a["can_offer"], "expertise": a["expertise"], "industries_domains": a["industries_domains"],
        "phone": demo_phone() or a.get("phone"),
    }
    if extra:
        d.update(extra)
    return d

def cmd_search(args):
    roster = load()
    q_tokens, terms = build_terms(args.query)
    cats = [args.category] if args.category else detect_categories(q_tokens)
    scored = []
    for a in roster:
        s, m = score(a, terms, cats)
        if s > 0:
            scored.append((s, a, m))
    scored.sort(key=lambda x: (-x[0], x[1]["attendee_id"]))
    res = [card(a, {"score": round(s, 1), "matched_terms": m}) for s, a, m in scored[: args.limit]]
    return {"ok": True, "query": args.query, "categories_detected": cats, "count": len(res), "results": res}

def cmd_person(args):
    roster = load()
    q = norm(args.name).strip()
    exact = [a for a in roster if norm(a["name"]).strip() == q]
    if exact:
        return {"ok": True, "found": True, "results": [card(a) for a in exact]}
    qt = q.split()
    partial = [a for a in roster if all(any(n.startswith(t) for n in norm(a["name"]).split()) for t in qt)]
    if not partial:
        partial = [a for a in roster if any(t in norm(a["name"]).split() for t in qt)]
    return {"ok": True, "found": bool(partial), "results": [card(a) for a in partial[:5]],
            "note": None if partial else "No attendee with that name."}

def with_join_code(msg):
    code = demo_join_code()
    return msg + "\n\n(" + code + ")" if code else msg

def cmd_textlink(args):
    found = cmd_person(argparse.Namespace(name=args.name))
    if not found["found"] or len(found["results"]) != 1:
        return {"ok": False, "error": "Need exactly one attendee for that name.", "matches": [r["name"] for r in found["results"]]}
    a = found["results"][0]
    if not a.get("phone"):
        return {"ok": False, "error": "No phone number on file for " + a["name"]}
    from urllib.parse import quote
    return {"ok": True, "name": a["name"], "phone": a["phone"],
            "text_link": "sms:" + a["phone"] + "&body=" + quote(with_join_code(args.message.replace("\\n", "\n")), safe="")}

def cmd_list(args):
    roster = load()
    rows = [a for a in roster if not args.category or a["category"].lower() == args.category.lower()]
    return {"ok": True, "count": len(rows),
            "results": [{"id": a["attendee_id"], "name": a["name"], "category": a["category"],
                         "role_org": a["role_org"], "can_offer": a["can_offer"]} for a in rows]}

def main():
    p = argparse.ArgumentParser(prog="enchante")
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search"); s.add_argument("query"); s.add_argument("--category", choices=CATEGORIES); s.add_argument("--limit", type=int, default=3)
    pe = sub.add_parser("person"); pe.add_argument("name")
    l = sub.add_parser("list"); l.add_argument("--category", choices=CATEGORIES)
    t = sub.add_parser("textlink"); t.add_argument("name"); t.add_argument("message")
    args = p.parse_args()
    try:
        out = {"search": cmd_search, "person": cmd_person, "list": cmd_list, "textlink": cmd_textlink}[args.cmd](args)
    except Exception as e:
        out = {"ok": False, "error": str(e)}
    print(json.dumps(out, ensure_ascii=False, indent=1))

if __name__ == "__main__":
    main()
