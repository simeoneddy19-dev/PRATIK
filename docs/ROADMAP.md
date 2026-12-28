# Feuille de route et dépendances

1. **Fondations (priorité P0)** — projet Supabase dev/staging, migrations testées, Auth, profil et rôles, RLS avec comptes student/teacher/admin.
2. **Catalogue (P0)** — matières, cours publiés, page détail, recherche et Storage.
3. **Étudiant (P0)** — tableau de bord, inscription cours, entitlements, reprise activité.
4. **Enseignant (P0)** — demande d'approbation, éditeur cours/chapitre/activité, brouillon/publication.
5. **Paiements manuels (P0)** — dépôt de référence/preuve, console admin, vérification relevé, transaction serveur, accès 90 jours, audit.
6. **Moteur de quiz (P1)** — QCM, vrai/faux, texte, numérique; sauvegarde tentative et correction sécurisée.
7. **Admin & finance (P1)** — modération, commissions configurables, registre/payouts manuels.
8. **Gamification (P2)** — ledger de points côté serveur, badges, classement hebdomadaire, défi du jour.
9. **Duels/compétitions (P2)** — invitation, statuts, scoring côté serveur, prévention abus.
10. **Production (P0 avant ouverture)** — tests e2e, tests RLS adversariaux, contrôle uploads, emails, observabilité, sauvegardes, politique confidentialité, conditions enseignants, déploiement.

## Dépendances externes
- Supabase : projet, URL/clé anon, politiques RLS, Storage, Edge Functions.
- Hébergement (Vercel ou similaire) et dépôt GitHub.
- Email transactionnel à sélectionner.
- Domaine et URLs Auth.
- Définir méthode de dépôt/virement et devise au lancement.
- Définir contrat/commission et conditions de remboursement.
