# PRATIK — Aprann. Pratike. Reyisi.

Starter technique organisé selon le cahier des charges. Il comprend une interface React responsive, un moteur de correction de base et une première migration SQL/RLS. **Ce n'est pas encore une plateforme production complète** : les parcours Auth, paiement, création des cours, administration et compétitions nécessitent encore leur implémentation et leurs tests d'intégration.

## Stack
- React 18 + TypeScript + Vite
- Supabase Auth / PostgreSQL / Storage (à configurer)
- Vitest pour tests du moteur de correction

## Pré-requis
Node.js 20+ et npm. Un projet Supabase séparé est nécessaire pour le backend.

## Lancement local
1. Décompresser le ZIP et ouvrir le dossier `pratik`.
2. Copier `.env.example` vers `.env.local`.
3. Renseigner `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` depuis les paramètres du projet Supabase.
4. Dans un terminal : `npm install`
5. `npm run dev`
6. Ouvrir l'URL Vite affichée (habituellement `http://localhost:5173`).

Sans configuration Supabase, l'interface de démonstration affiche la landing page; les fonctions backend ne sont pas activées.

## Tests
`npm test` (Vitest) et `npm run build`.

## Base de données
Migration initiale : `supabase/migrations/0001_initial_schema.sql`. Examiner la migration, l'appliquer à un projet de test Supabase et effectuer des tests RLS multi-rôles avant toute donnée réelle. Des fonctions server-side sont encore nécessaires pour approbation de paiement, création d'entitlement, scoring sécurisé et élévation des rôles.

## Premier administrateur
Ne pas modifier directement le rôle depuis le client web. Mettre en place une procédure d'élévation initiale via SQL exécuté par un opérateur autorisé dans le tableau de bord Supabase, après création du compte et contrôle de son UUID. À formaliser en procédure sécurisée pour production.

## Principes sécurité
- Ne jamais committer `.env.local`.
- Ne jamais exposer `service_role`.
- Les politiques SQL incluses sont une base de travail, pas une attestation de sécurité.
- Faire une revue de sécurité indépendante et des tests RLS adversariaux avant lancement.

## État des livrables
- [x] Structure frontend React/Vite/TypeScript
- [x] Première landing page responsive (contenu prototype)
- [x] Utilitaire de correction textuelle/numérique simple
- [x] Tests unitaires du moteur de correction écrits
- [x] Schéma SQL de démarrage avec tables principales et politiques RLS de base
- [ ] Authentification complète (inscription, connexion, récupération)
- [ ] Catalogue connecté à PostgreSQL
- [ ] Espaces étudiant, enseignant, administrateur fonctionnels
- [ ] Workflow paiement manuel + activation sécurisée de 90 jours
- [ ] Upload Storage contrôlé et pages de contenu
- [ ] Types d'activités avancés et correction comptable
- [ ] Points/badges/classements et duels sécurisés
- [ ] Notifications email
- [ ] Tests RLS et end-to-end complets
- [ ] Déploiement, sauvegardes, monitoring et validation humaine

## Documentation
- `docs/ARCHITECTURE.md` : architecture et modules
- `docs/ROADMAP.md` : étapes et dépendances
