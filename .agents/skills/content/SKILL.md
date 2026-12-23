---
name: content
description: >-
  Crée des contenus marketing, SEO, posts réseaux sociaux, newsletters et
  messages de demande d'avis alignés avec l'identité de marque. À utiliser dès
  que l'utilisateur demande un article SEO, une page de service/produit, un post
  LinkedIn/Instagram/Facebook/GBP, un calendrier éditorial ou une séquence
  d'emails marketing.
---

# Production de contenu, SEO & avis clients

---

## Étape 1 — Contexte obligatoire avant rédaction

Lire systématiquement avant d'écrire une seule ligne :
1. `brand/identity.md` (positionnement, voix, tutoiement/vouvoiement, handles)
2. `brand/rules.md` (style maison, mots IA bannis, formatage par canal)
3. `offer/catalog.md` et `offer/coverage.md` (offres réelles, prix exacts, exclusions strictes, zones)
4. `market/icp.md` et `market/social-proof.md` (douleurs, verbatims clients, preuves vérifiées)

> Si le contenu porte sur un chantier durable ou une campagne multi-supports, créer d'abord un dossier dans `projects/AAAA-MM-nom-campagne/` depuis `projects/_template/`.

---

## Étape 2 — Choisir le gabarit adapté

### A. Page SEO ou article de blog
- **Intention de recherche** : définir 1 mot-clé principal + 3 à 5 mots-clés secondaires / questions réelles de l'ICP.
- **Structure recommandée** :
  1. `H1` clair orienté bénéfice + mot-clé principal (60 caractères max pour le `<title>`).
  2. `Meta description` (145–155 caractères) avec proposition de valeur + CTA.
  3. **Introduction courte (3–4 lignes)** : répond immédiatement à la question du lecteur (pas d'intro générique).
  4. **Corps structuré (`H2` / `H3`)** : listes courtes, tableau récapitulatif ou comparatif, preuves tirées de `market/social-proof.md`.
  5. **Bloc réassurance & exclusions claires** (si pertinent, selon `offer/catalog.md`).
  6. **FAQ (3 à 5 questions réelles)** basées sur les objections de `market/icp.md`.
  7. **CTA final unique** vers `{{LIEN_CTA_PRINCIPAL}}` ou le contact de `offer/coverage.md`.

### B. Post réseaux sociaux (LinkedIn, Instagram, Facebook, Google Business Profile)
- **Hook (lignes 1–2)** : observation terrain, chiffre concret, erreur fréquente ou question directe de l'ICP.
- **Développement** : 1 seule idée forte, phrases courtes, exemples concrets, zéro pavé.
- **Preuve / Conseil actionnable** : ce que le lecteur peut appliquer ou vérifier tout de suite.
- **CTA unique** : 1 seule action demandée (commenter, enregistrer, cliquer, appeler ou écrire en DM).

### C. Messages de demande d'avis clients
- S'appuyer sur `ops/scripts.md` (section 4) et `offer/coverage.md` (`{{LIEN_AVIS}}`).
- Produire 3 variantes adaptées au canal : **SMS / WhatsApp** (3 lignes max), **Email post-livraison** (court + lien direct), **Relance douce J+5** (1 fois max, jamais insistante).

---

## Étape 3 — Contrôle qualité avant livraison

Passer systématiquement cette checklist sur chaque texte produit :

- [ ] **Zéro mot banni** de `brand/rules.md` (*révolutionnaire, incontournable, propulser, clé en main, n'hésitez pas…*).
- [ ] **Exactitude commerciale** : aucun tarif, délai ou zone inventé ; aucune prestation exclue dans `offer/catalog.md` n'est mentionnée comme disponible.
- [ ] **Exactitude sociale** : aucune statistique ou avis inventé (uniquement ceux de `market/social-proof.md`).
- [ ] **Lisibilité** : phrases courtes, typographie française propre (espaces insécables, `€ TTC` / `€ HT`).
- [ ] **CTA présent et cohérent** avec `offer/coverage.md`.
