---
name: video-edit
description: >-
  Planifie, scripte et prépare le montage de vidéos courtes verticales (Reels,
  Shorts, TikTok) ou tutoriels avec FFmpeg. À utiliser lorsque l'utilisateur
  demande un script vidéo, un découpage de montage, un export 9:16, des
  sous-titres ou l'automatisation du rendu vidéo.
---

# Production & montage vidéo (Reels, Shorts, TikTok)

---

## Étape 1 — Préparer le contexte

1. Lire `brand/identity.md` (couleurs HEX, polices, voix) et `brand/rules.md` (mots bannis, rythme).
2. Vérifier `offer/catalog.md` pour que la promesse et le CTA soient conformes (zéro hors-périmètre).
3. Créer un dossier de travail dans `projects/AAAA-MM-nom-video/` depuis `projects/_template/`.

> **Hygiène Git obligatoire** : les rushes et exports (`.mp4`, `.mov`, `.mkv`, `.wav`) sont **ignorés par `.gitignore`**. Ne jamais forcer leur ajout dans Git ; les conserver en local ou sur le stockage cloud défini dans `ops/tools.md`.

---

## Étape 2 — Script vidéo courte (30–60 s)

Respecter la structure en 4 temps (environ 80 à 150 mots parlés) :

1. **Hook (0–3 s)** : phrase choc visuelle ou verbale liée à une douleur de `market/icp.md` (aucune intro « Bonjour à tous, aujourd'hui on va voir… »).
2. **Problème / Contexte (3–12 s)** : montrer concrètement la situation réelle (écran, produit, avant/après, geste terrain).
3. **Solution / Preuve (12–45 s)** : 1 à 3 étapes claires, visuels dynamiques (changement de plan ou zoom toutes les 3–5 s).
4. **CTA clair (45–60 s)** : 1 seule action directe liée à `offer/coverage.md`.

Livrer le script sous forme de tableau `Temps | Visuel / Plan | Voix-off / Texte parlé | Texte à l'écran`.

---

## Étape 3 — Préparation & rendu technique (FFmpeg)

Pour formater un rush en **9:16 vertical (1080×1920, H.264, 30 fps, audio normalisé -14 LUFS)** prêt pour Instagram Reels, YouTube Shorts et TikTok, utiliser le script dédié :

- Script : [prepare_vertical.sh](./scripts/prepare_vertical.sh)

Exemple d'exécution :
```bash
bash .agents/skills/video-edit/scripts/prepare_vertical.sh <entree.mp4> <sortie_9x16.mp4>
```

### Zones de sécurité (*Safe Zones*) pour les sous-titres et textes
- Garder les textes et sous-titres dans la zone centrale : **marge haute ≥ 220 px**, **marge basse ≥ 380 px**, **marges latérales ≥ 80 px** (pour éviter le chevauchement avec l'interface Reels/TikTok/Shorts).
- Utiliser les couleurs et polices définies dans `brand/identity.md`.

---

## Étape 4 — Vérification avant publication

1. Vérifier la vidéo exportée avec `ffprobe` (résolution `1080x1920`, codec `h264`, audio `aac`, durée < 60 s pour Shorts/Reels rapides).
2. Rédiger la **légende d'accompagnement** (en appliquant le skill `content`) + 3 à 5 hashtags ciblés (pas de bloc de 30 hashtags génériques).
3. Enregistrer le script final et la légende dans `projects/AAAA-MM-nom-video/final/`.
