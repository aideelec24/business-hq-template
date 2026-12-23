---
name: business-onboarding
description: >-
  Initialise un nouveau business dans un dépôt cloné depuis business-hq-template.
  À utiliser lorsque les fichiers contiennent encore des placeholders {{...}},
  que l'utilisateur démarre une nouvelle activité, ou qu'il demande de configurer
  son Business HQ. Pose 10 questions ciblées puis remplit automatiquement brand/,
  offer/, market/, ops/ et AGENTS.md.
---

# Onboarding d'un nouveau business (10 questions)

Ce skill transforme un dépôt vierge `business-hq-template` en un **Business HQ opérationnel** adapté à n'importe quel métier (artisan local, SaaS, e-commerce, agence, conseil, infoproduit).

---

## Étape 1 — Vérifier l'état du dépôt

1. Vérifier si `AGENTS.md`, `brand/identity.md` et `offer/catalog.md` contiennent des placeholders `{{...}}`.
2. Si le dépôt est **déjà configuré** pour un autre business, **arrêter et prévenir l'utilisateur** : rappeler la règle *1 dépôt dédié par business* pour éviter d'écraser une marque existante.

---

## Étape 2 — Poser les 10 questions ciblées

Poser les questions de manière fluide (en **2 vagues de 5 questions** pour ne pas submerger l'utilisateur, ou en une seule fois si l'utilisateur le demande). Ne jamais inventer de réponses.

### Vague 1 — Identité, offre & périmètre (Questions 1 à 5)
1. **Identité** : Quel est le nom commercial du business, son type d'activité (artisan, SaaS, e-com, conseil…) et sa promesse en une phrase ?
2. **Offres & tarifs** : Quelles sont tes 1 à 3 offres principales (contenu, prix HT/TTC, délais) et ta politique de devis / essai / acompte ?
3. **Exclusions strictes** : Qu'est-ce que tu refuses catégoriquement de faire (prestations, produits, fonctionnalités ou demandes hors périmètre) ?
4. **Zones, horaires & contacts** : Quels sont tes horaires, ta zone géographique ou mode de livraison, et tes coordonnées publiques (téléphone, email, site, réseaux) ?
5. **Ton & style** : Tutoiement ou vouvoiement ? Quel ton veux-tu adopter, et y a-t-il des mots/clichés que tu veux bannir ou au contraire utiliser ?

### Vague 2 — Marché, preuves, légal & objectifs (Questions 6 à 10)
6. **Client idéal (ICP)** : Qui est ton client idéal, quel événement déclenche son achat, et quelles sont ses 3 plus grosses douleurs ?
7. **Objections & concurrence** : Quelles objections reviennent le plus souvent, et qu'est-ce qui te différencie réellement de tes concurrents ?
8. **Preuves sociales** : Quels chiffres vérifiés, certifications, notes/avis ou cas clients peux-tu déjà mettre en avant ?
9. **Cadre légal & outils** : Quelle est ta forme juridique / régime TVA / assurances obligatoires (si applicable), et quels outils principaux utilises-tu (CRM, facturation, site, stockage Drive — **sans aucun mot de passe ni clé API**) ?
10. **Objectif à 90 jours** : Quel est ton objectif prioritaire du trimestre (CA, clients, avis, trafic) et ton canal d'acquisition principal ?

---

## Étape 3 — Remplir automatiquement tous les dossiers

À partir des réponses obtenues, mettre à jour proprement les fichiers suivants (en français, en respectant `brand/rules.md`) :

1. **`AGENTS.md`** : passer `{{STATUT_DEPOT}}` à `ACTIF — <Nom de l'entreprise>` et remplacer `{{NOM_ENTREPRISE}}`.
2. **`brand/identity.md`** & **`brand/rules.md`** : identité, pitch, voix, charte, handles, mots interdits et lexique maison.
3. **`offer/catalog.md`** & **`offer/coverage.md`** : grille tarifaire, régime TVA, garanties, exclusions strictes, horaires, zones et contacts publics.
4. **`market/icp.md`**, **`market/social-proof.md`** & **`market/competitors.md`** : profil client, douleurs, objections + réponses, preuves vérifiées, différenciation.
5. **`ops/scripts.md`**, **`ops/legal.md`**, **`ops/tools.md`**, **`ops/kpis.md`** & **`ops/decisions.md`** :
   - Adapter les scripts de qualification/refus/relance/avis au métier.
   - Remplir les mentions légales et la stack d'outils (**vérifier zéro secret / zéro clé API**).
   - Renseigner l'objectif trimestriel et l'entrée initiale dans `ops/decisions.md` avec la date du jour.

> Si une information n'est pas encore connue (ex. SIRET en attente ou logo pas encore créé), indiquer clairement `[À compléter]` au lieu d'inventer.

---

## Étape 4 — Audit & validation finale

Avant de conclure, vérifier systématiquement :

1. Lancer une recherche rapide des `{{` restants dans le dépôt pour lister à l'utilisateur les champs marqués `[À compléter]` ou restés vides.
2. Vérifier qu'aucun secret, mot de passe, clé API ou donnée personnelle brute de client n'a été écrit dans les fichiers suivis par Git.
3. Présenter un **résumé clair** des fichiers complétés et proposer 2 ou 3 premières actions concrètes dans `projects/` (ex. page d'offre, 5 premiers posts/Reels, kit de demande d'avis).
