#!/usr/bin/env python3
"""يبني كروت التطبيقات في الصفحة الرئيسية وصفحة التطبيقات من ملف واحد: data/apps.json.

بيستبدل اللي بين <!-- APPS:START --> و <!-- APPS:END --> في index.html و apps/index.html،
فالصفحتين مستحيل يختلفوا عن بعض.
"""
import html, json, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
APPS = json.loads((ROOT / "data" / "apps.json").read_text(encoding="utf-8"))
START, END = "<!-- APPS:START -->", "<!-- APPS:END -->"


def card(a):
    e = lambda s: html.escape(s, quote=True)
    status = f'<span class="chip {e(a["status"]["class"])}">{e(a["status"]["text"])}</span>'
    play = ""
    if a.get("play"):
        play = (f'<a class="playbtn" href="{e(a["play"])}" target="_blank" rel="noopener">'
                f'فتح على Google Play</a>')
    return (
        f'<div data-cat="{e(a["cat"])}"><div class="cell">'
        f'<a class="card app" href="{e(a["href"])}" style="--a1:{a["a1"]};--a2:{a["a2"]}">'
        f'<div class="aico imgi"><img src="{e(a["icon"])}" alt="{e(a["title"])}" width="512" height="512" loading="lazy"></div>'
        f'<h3>{e(a["title"])}</h3><p>{e(a["desc"])}</p>'
        f'<div class="row">{status}<span class="chip">{e(a["cat"])}</span></div>'
        f'</a>{play}</div></div>'
    )


def build():
    body = START + "".join(card(a) for a in APPS) + END
    for rel in ("index.html", "apps/index.html"):
        p = ROOT / rel
        s = p.read_text(encoding="utf-8")
        i, j = s.find(START), s.find(END)
        if i == -1 or j == -1:
            sys.exit(f"{rel}: markers missing")
        s = s[:i] + body + s[j + len(END):]
        p.write_text(s, encoding="utf-8")
        print(f"{rel}: {len(APPS)} apps written")


if __name__ == "__main__":
    build()
