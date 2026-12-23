# Business HQ — Template réutilisable

Architecture modulaire et 100 % agnostique du métier (artisan local, SaaS, e-commerce, agence, conseil, infoproduit) conçue pour piloter une entreprise avec des agents IA (**Antigravity**, **Claude Code**, **Codex**).

---

## Organisation multi-business recommandée

> **Règle d'or : 1 dépôt template → 1 dépôt dédié par business.**

Ne mélange jamais deux entreprises dans le même dépôt : cela évite toute fuite de contexte (mauvais tarifs, mauvais ton, mauvaise zone géographique ou confusion de marque) par les agents IA.

### Démarrer un nouveau business en 3 étapes

1. **Créer un dépôt dédié à partir de ce template** :
   - Sur GitHub : active l'option **Template repository** dans *Settings* de `business-hq-template`, puis clique sur **Use this template** pour chaque nouvelle activité (ex. `hq-mon-entreprise`).
   - Ou en local :
     ```bash
     git clone <url-business-hq-template> hq-mon-business
     cd hq-mon-business
     rm -rf .git && git init
     ```
2. **Lancer l'onboarding guidé** : ouvre le dépôt avec Antigravity ou Claude Code et demande :
   > *« Lance le skill `business-onboarding` pour configurer mon nouveau business. »*
   L'agent te posera **10 questions ciblées** et remplira automatiquement `brand/`, `offer/`, `market/`, `ops/` et `AGENTS.md`.
3. **Produire et itérer** : crée chaque nouveau chantier dans `projects/AAAA-MM-nom-projet/` en dupliquant `projects/_template/`.

---

## Architecture du dépôt

```text
business-hq-template/
├── AGENTS.md                        # Source unique de vérité (Antigravity, Codex, etc.)
├── CLAUDE.md                        # Pointeur @AGENTS.md (+ notes Claude Code)
├── .gitignore                       # Sécurité (secrets, PII) & exclusion médias lourds
├── .agents/
│   └── skills/                      # Skills au format standard Agent Skills (SKILL.md)
│       ├── business-onboarding/     # Onboarding en 10 questions pour un nouveau business
│       ├── client-comms/            # Qualification, devis, relances, réponses aux avis
│       ├── content/                 # SEO, posts réseaux, scripts, demandes d'avis
│       └── video-edit/              # Montage Reels / Shorts / TikTok + scripts FFmpeg
├── .claude/
│   └── skills -> ../.agents/skills  # Symlink : mêmes skills pour Claude Code et Antigravity
├── brand/                           # Identité, ton, charte, règles de style, assets légers
├── offer/                           # Catalogue offres/tarifs/exclusions & horaires/zones
├── market/                          # Client idéal (ICP), objections, preuves sociales, concurrence
├── ops/                             # Scripts commerciaux, légal, outils, KPIs, décisions
└── projects/                        # Projets actifs (_template/ et _archive/)
```

---

## Sécurité & hygiène Git

- **Jamais de secrets** (`.env`, clés API, mots de passe, tokens) dans les fichiers Markdown ou dans Git.
- **Jamais de données clients brutes** dans les fichiers suivis : utilise le dossier local `private/` (déjà ignoré par `.gitignore`).
- **Jamais de rushes/exports vidéo lourds** dans Git : `.mp4`, `.mov`, `.mkv`, `.wav`, etc. sont ignorés par défaut.
