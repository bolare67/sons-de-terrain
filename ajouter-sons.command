#!/usr/bin/env python3
"""Ajoute dans sons.js une fiche pour chaque nouveau fichier du dossier audio/.

Double-cliquer sur ce fichier dans le Finder, ou lancer : ./ajouter-sons.command
Les fiches existantes ne sont jamais modifiées.
"""
import json
import os
import re
import subprocess
import sys
import unicodedata
from pathlib import Path

DOSSIER = Path(__file__).resolve().parent
AUDIO = DOSSIER / "audio"
PHOTOS = DOSSIER / "photos"
SONS = DOSSIER / "sons.js"
FORMATS = {".mp3", ".m4a", ".wav", ".ogg", ".opus", ".flac", ".aac"}
IMAGES = {".jpg", ".jpeg", ".png", ".webp"}
CHAINE = r'"((?:[^"\\]|\\.)*)"'


def nfc(s):
    return unicodedata.normalize("NFC", s)


def simplifier(s):
    s = unicodedata.normalize("NFD", s).encode("ascii", "ignore").decode().lower()
    return re.sub(r"[^a-z0-9]+", "-", s).strip("-") or "son"


def valeurs(texte, champ):
    trouve = re.findall(r"\b" + champ + r"\s*:\s*" + CHAINE, texte)
    return [json.loads('"' + v + '"') for v in trouve]


def duree(fichier):
    """Durée lue avec afinfo (fourni avec macOS) ; vide si illisible."""
    try:
        r = subprocess.run(["afinfo", str(fichier)], capture_output=True, text=True)
    except OSError:
        return ""
    m = re.search(r"estimated duration:\s*([\d.]+)", r.stdout)
    if not m:
        return ""
    s = round(float(m[1]))
    h, m, s = s // 3600, s % 3600 // 60, s % 60
    return f"{h}:{m:02}:{s:02}" if h else f"{m}:{s:02}"


def demander(question, defaut="", choix=()):
    choix = sorted(set(filter(None, choix)))
    if choix:
        print("    déjà utilisés : " + ", ".join(choix))
    rep = input(f"  {question}{f' [{defaut}]' if defaut else ''} : ").strip()
    return nfc(rep) or defaut


def nom_sur(p):
    """Nom libre, sans espace ni accent, pour une adresse web fiable."""
    if re.fullmatch(r"[A-Za-z0-9._-]+", p.name):
        return p
    base, n = simplifier(p.stem), 2
    cible = p.with_name(base + p.suffix.lower())
    while cible.exists():
        cible, n = p.with_name(f"{base}-{n}{p.suffix.lower()}"), n + 1
    return cible


def choisir_photo(stem):
    """Propose la photo qui porte le même nom que le fichier audio."""
    dispo = [p for p in sorted(PHOTOS.iterdir()) if p.suffix.lower() in IMAGES] if PHOTOS.is_dir() else []
    if not dispo:
        return None
    defaut = next((nfc(p.name) for p in dispo if simplifier(p.stem) == simplifier(stem)), "")
    print("    dans photos/ : " + ", ".join(nfc(p.name) for p in dispo))
    while True:
        rep = demander("Photo (nom du fichier, - pour aucune)", defaut)
        if rep in ("", "-"):
            return None
        for p in dispo:
            if nfc(p.name).lower() == rep.lower():
                return p
        print("    Photo introuvable dans photos/.")


def inserer(texte, fiche):
    """Place la fiche à la fin de la liste SONS."""
    debut = re.search(r"const\s+SONS\s*=\s*\[", texte)
    fin = texte.rfind("];")
    if not debut or fin < debut.end():
        sys.exit("La liste SONS est introuvable dans sons.js. Rien n'a été modifié.")
    avant = texte[:fin].rstrip()
    if avant[-1] not in "[,}":
        sys.exit("La fin de la liste SONS est inattendue dans sons.js. Rien n'a été modifié.")
    v = {k: json.dumps(x, ensure_ascii=False) for k, x in fiche.items()}
    bloc = (
        f'  {{ id: {v["id"]}, fichier: {v["fichier"]}, photo: {v["photo"]}, titre: {v["titre"]},\n'
        f'    theme: {v["theme"]}, lieu: {v["lieu"]}, langue: {v["langue"]}, date: {v["date"]}, duree: {v["duree"]},\n'
        f'    description: {v["description"]},\n'
        f'    transcription: {v["transcription"]} }}'
    )
    return avant + ("," if avant[-1] == "}" else "") + "\n" + bloc + "\n" + texte[fin:]


def main():
    texte = SONS.read_text(encoding="utf-8")
    connus = {nfc(f) for f in valeurs(texte, "fichier")}
    for f in sorted(connus):
        if not (DOSSIER / f).exists():
            print(f"Attention : une fiche cite {f}, mais ce fichier n'existe pas.")

    nouveaux = [p for p in sorted(AUDIO.iterdir())
                if p.suffix.lower() in FORMATS and not p.name.startswith(".")
                and nfc(f"audio/{p.name}") not in connus]
    if not nouveaux:
        print("Aucun nouveau fichier audio : sons.js est à jour.")
        return

    print(f"{len(nouveaux)} nouveau(x) fichier(s). Entrée = garder la proposition ou laisser vide.")
    ajouts = 0
    for p in nouveaux:
        print(f"\n— {p.name}")
        taille = p.stat().st_size / 1024 ** 2
        if taille > 25:
            print(f"  Attention : {taille:.0f} Mo. L'envoi par le site de GitHub est limité à 25 Mo par fichier.")
        if demander("Créer la fiche ? (o/n)", "o").lower().startswith("n"):
            print("  Sans fiche. Si ce son est confidentiel, sortez-le du dossier audio avant l'envoi sur GitHub.")
            continue
        titre = demander("Titre", nfc(re.sub(r"[_-]+", " ", p.stem)).strip().capitalize())
        fiche = {"titre": titre}
        for champ, nom in (("theme", "Thème"), ("lieu", "Lieu"), ("langue", "Langue")):
            fiche[champ] = demander(nom, choix=valeurs(texte, champ))
        fiche["date"] = demander("Date ou année")
        fiche["description"] = demander("Description courte")
        fiche["transcription"] = demander("Transcription (facultatif)")
        photo = choisir_photo(p.stem)
        fiche["duree"] = duree(p)

        ids, base, n = set(valeurs(texte, "id")), simplifier(titre), 2
        fiche["id"] = base
        while fiche["id"] in ids:
            fiche["id"], n = f"{base}-{n}", n + 1

        cible = nom_sur(p)
        fiche["fichier"] = f"audio/{cible.name}"
        cible_photo = nom_sur(photo) if photo else None
        fiche["photo"] = f"photos/{cible_photo.name}" if photo else ""

        nouveau = inserer(texte, fiche)
        for avant, apres in ((p, cible), (photo, cible_photo)):
            if avant != apres:
                avant.rename(apres)
                print(f"  Fichier renommé : {apres.name}")
        temp = SONS.with_name("sons.js.tmp")
        temp.write_text(nouveau, encoding="utf-8")
        os.replace(temp, SONS)
        texte = nouveau
        ajouts += 1
        print("  Fiche ajoutée.")
    print(f"\nTerminé : {ajouts} fiche(s) ajoutée(s) dans sons.js.")


if __name__ == "__main__":
    try:
        main()
    except (KeyboardInterrupt, EOFError):
        print("\nArrêté. Les fiches déjà terminées sont enregistrées.")
