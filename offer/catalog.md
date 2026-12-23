# Catalogue des offres & tarifs — {{NOM_ENTREPRISE}}

> Dernière mise à jour : `{{DATE_MAJ}}`  
> **Règle agent** : ne jamais citer un prix absent de ce fichier et ne jamais proposer une prestation listée dans les exclusions.

---

## 1. Modèle économique & affichage des prix

- **Type de clientèle** : `{{B2C_OU_B2B}}` *(B2C → affichage TTC obligatoire / B2B → HT + mention TVA)*
- **Devise & régime TVA** : `{{REGIME_TVA}}` *(ex. TVA non applicable art. 293 B du CGI / TVA 20 % / TVA réduite 10 % selon conditions)*
- **Modalités de paiement** : `{{MOYENS_PAIEMENT}}` *(CB, virement, Stripe, prélèvement, espèces, etc.)*
- **Acompte / Facturation** : `{{CONDITIONS_PAIEMENT}}` *(ex. 30 % à la commande, abonnement mensuel sans engagement, paiement à réception)*

---

## 2. Grille des offres principales

| Offre / Produit | Pour qui | Ce qui est inclus | Prix | Délai / Fréquence |
| :--- | :--- | :--- | :--- | :--- |
| **`{{OFFRE_1_NOM}}`** | `{{OFFRE_1_CIBLE}}` | `{{OFFRE_1_CONTENU}}` | `{{OFFRE_1_PRIX}}` | `{{OFFRE_1_DELAI}}` |
| **`{{OFFRE_2_NOM}}`** | `{{OFFRE_2_CIBLE}}` | `{{OFFRE_2_CONTENU}}` | `{{OFFRE_2_PRIX}}` | `{{OFFRE_2_DELAI}}` |
| **`{{OFFRE_3_NOM}}`** | `{{OFFRE_3_CIBLE}}` | `{{OFFRE_3_CONTENU}}` | `{{OFFRE_3_PRIX}}` | `{{OFFRE_3_DELAI}}` |

---

## 3. Options, frais annexes & majorations

- **Frais de déplacement / livraison / onboarding** : `{{FRAIS_ANNEXES}}`
- **Majorations (urgence, soir, week-end, express)** : `{{MAJORATIONS}}`
- **Devis / Essai gratuit / Diagnostic** : `{{POLITIQUE_DEVIS_OU_ESSAI}}`

---

## 4. Garanties & politique d'annulation / remboursement

- **Garantie commerciale / produit / service** : `{{GARANTIES}}`
- **Politique d'annulation / rétractation / remboursement** : `{{POLITIQUE_REMBOURSEMENT}}`

---

## 5. Exclusions strictes (Ce que nous NE faisons PAS)

> **Important** : l'agent doit systématiquement refuser poliment ou rediriger ces demandes (voir `ops/scripts.md`).

- ❌ `{{EXCLUSION_1}}` *(ex. pour un artisan : pas de clim/IRVE ; pour un SaaS : pas d'hébergement on-premise ; pour une agence : pas de gestion de réseaux sociaux)*
- ❌ `{{EXCLUSION_2}}`
- ❌ `{{EXCLUSION_3}}`

### Politique de redirection (si hors périmètre)
- `{{POLITIQUE_REDIRECTION}}` *(ex. décliner simplement en expliquant notre spécialité, ou recommander un partenaire)*
