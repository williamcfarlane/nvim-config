"""Build CHEATSHEET.html from CHEATSHEET.md (headings, tables, paragraphs only)."""
import html
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "CHEATSHEET.md"
TARGET = ROOT / "CHEATSHEET.html"

STYLE = """
:root { --bg:#1a1b26; --card:#24283b; --text:#c0caf5; --muted:#7982a9;
        --accent:#7aa2f7; --key:#414868; --keytext:#e0af68; --line:#2f3549; }
* { box-sizing:border-box; }
body { margin:0; padding:28px 32px; background:var(--bg); color:var(--text);
       font:14px/1.45 -apple-system, BlinkMacSystemFont, "SF Pro Text", sans-serif; }
h1 { margin:0 0 4px; font-size:26px; color:var(--accent); }
.intro { color:var(--muted); margin:0 0 22px; }
.grid { columns:340px; column-gap:20px; }
section { break-inside:avoid; background:var(--card); border-radius:10px;
          padding:14px 16px 10px; margin:0 0 20px; }
h2 { margin:0 0 8px; font-size:15px; letter-spacing:.04em; text-transform:uppercase; color:var(--accent); }
table { width:100%; border-collapse:collapse; }
th { display:none; }
td { padding:5px 0; border-top:1px solid var(--line); vertical-align:top; }
tr:first-child td { border-top:none; }
td:first-child { width:46%; padding-right:10px; }
kbd { display:inline-block; background:var(--key); color:var(--keytext); border-radius:5px;
      padding:1px 6px; margin:1px 0; font:12.5px/1.5 "SF Mono", Menlo, monospace; white-space:nowrap; }
section p { margin:8px 0 4px; color:var(--muted); font-size:13px; }
strong { color:var(--text); }
"""


def inline(text):
    text = html.escape(text, quote=False)
    text = re.sub(r"`([^`]+)`", r"<kbd>\1</kbd>", text)
    return re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", text)


def table_cells(line):
    # Split on pipes that aren't inside `code` (e.g. the `a | b` search syntax).
    cells, current, in_code = [], "", False
    for ch in line.strip().strip("|"):
        if ch == "`":
            in_code = not in_code
        if ch == "|" and not in_code:
            cells.append(current.strip())
            current = ""
        else:
            current += ch
    cells.append(current.strip())
    return cells


def build():
    title, intro, sections = "Cheat Sheet", [], []
    for line in SOURCE.read_text().splitlines():
        if line.startswith("# "):
            title = line[2:].strip()
        elif line.startswith("## "):
            sections.append({"title": line[3:].strip(), "parts": []})
        elif not line.strip() or re.fullmatch(r"\|[-| ]+\|", line.strip()):
            continue
        elif line.startswith("|"):
            sections[-1]["parts"].append(("row", table_cells(line)))
        elif sections:
            sections[-1]["parts"].append(("p", line))
        else:
            intro.append(line)

    out = [f"<!DOCTYPE html><html lang='en'><head><meta charset='utf-8'>"
           f"<title>{html.escape(title)}</title><style>{STYLE}</style></head><body>",
           f"<h1>{inline(title)}</h1>"]
    out += [f"<p class='intro'>{inline(p)}</p>" for p in intro]
    out.append("<div class='grid'>")
    for section in sections:
        out.append(f"<section><h2>{inline(section['title'])}</h2>")
        rows = [cells for kind, cells in section["parts"] if kind == "row"]
        if rows:
            out.append("<table>")
            out.append("".join(f"<th>{inline(c)}</th>" for c in rows[0]))
            for cells in rows[1:]:
                out.append("<tr>" + "".join(f"<td>{inline(c)}</td>" for c in cells) + "</tr>")
            out.append("</table>")
        out += [f"<p>{inline(text)}</p>" for kind, text in section["parts"] if kind == "p"]
        out.append("</section>")
    out.append("</div></body></html>")
    TARGET.write_text("\n".join(out))
    print(f"Wrote {TARGET}")


if __name__ == "__main__":
    build()
