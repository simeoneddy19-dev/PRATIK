# Architecture PRATIK

## Découpage proposé
- `src/app` : routage et layout (à ajouter avec le parcours de connexion)
- `src/features/auth` : auth Supabase, profils, rôles
- `src/features/catalog` : matières, cours publics, filtres
- `src/features/student` : tableau de bord, accès, progression, tentatives
- `src/features/teacher` : profil, authoring, activités, ventes
- `src/features/admin` : revue enseignants/cours, paiements, paramètres
- `src/features/payments` : demande manuelle et statut
- `src/features/learning-engine` : types de questions, grading et feedback
- `src/features/gamification` : points, badges, leaderboard, duels
- `src/lib` : client Supabase, validation, utilitaires
- `supabase/migrations` : versionnement SQL
- Edge Functions/server trusted layer : décisions sensibles (rôle, paiement, entitlement, scoring points)

## Données principales
Profiles connectés à auth.users; Course -> Subject; Course -> Chapters -> Activities -> Questions; Student -> Attempts; PaymentRequest validée -> Entitlement; points/badges, compétition et duel.

## Paiement
Demande enregistrée avec preuve et référence, état `pending`. L'admin compare au relevé réel. Un endpoint serveur vérifie que l'acteur est admin, change le statut, journalise la revue, et crée un accès avec expiration `approved_at + interval '90 days'` dans une transaction idempotente. Aucun accès n'est accordé par le navigateur ni par la seule preuve image.

## Rôles
Rôle dans profil protégé; aucune interface cliente ne doit pouvoir s'octroyer `admin`. Le bootstrap admin est une opération opérateur protégée, puis auditable. RLS sur chaque table et politiques Storage à écrire/tester.

## Choix différés/externes
Domaine, région Supabase, politique de sauvegarde, fournisseur email, quotas médias, conditions contractuelles, monnaie et modes de paiement locaux, et commission contractuelle sont à décider/configurer.
