# AGIR Finance - Journal de Bord du Projet

Ce document sert de mémoire à long terme pour le développement du projet AGIR Finance. Il doit être lu par l'agent IA à chaque nouvelle session et mis à jour après chaque avancée significative.

## État Actuel (Dernière mise à jour : 17 Juillet 2026)

### 🎉 PROJET TERMINÉ : ARCHITECTURE COMPLÈTE 🎉

Les **16 Microservices** prévus dans le cahier des charges (selon l'architecture Equity Bank) sont officiellement initialisés, implémentés et interconnectés.

#### 1. Services Métiers (Inclusion Financière)
- **`compte-service`** : Coffre-fort, gestion des soldes, limites KYC Tier 1/Tier 2.
- **`kyc-service`** : Onboarding et Vérification d'Identité.
- **`credit-service`** : Octroi de crédits et échéanciers.
- **`groupe-service`** : Crédit de Groupe / Tontine Digitale (pression positive).
- **`communaute-service`** : Cautions Morales et validation par les garants/pairs.
- **`tarification-service`** : Moteur Zéro Frais Cachés (plafonnement pénalités).
- **`mobilemoney-service`** : Dépôts/Retraits Orange/MTN/Moov avec CircuitBreaker.
- **`virement-service`** : Transferts internes, reçus et historique.
- **`carte-service`** : Gestion des cartes (physiques/virtuelles) avec Tokenisation PCI.
- **`contrat-service`** : Génération des PDF de prêt et signatures électroniques.
- **`franchise-service`** : Gestion des Agents Bancaires (Points de Service).
- **`notification-service`** : Moteur asynchrone SMS/Push.
- **`dashboard-service`** : BFF pour l'agrégation de données.

#### 2. Services d'Infrastructure
- **`gateway-service`** : API Gateway unifiée.
- **`discovery-service`** : Serveur d'enregistrement Eureka.
- **`config-server`** : Serveur de configuration centralisée.

### Base de données et Infrastructure
Docker tourne sur la machine de l'utilisateur. PostgreSQL, RabbitMQ et Redis sont pleinement opérationnels et les 13 bases de données ont été créées avec succès.

### Résolution des Problèmes Récents
- **PostgreSQL "Too many clients" / "Schema Validation"** : Résolu en augmentant `max_connections` à 500 dans Docker et en basculant Hibernate sur `update` pour la création initiale.
- **Port 8080 Conflits** : Résolu en forçant `server.port=0` (ports dynamiques) pour tous les services métiers afin de libérer le 8080 pour la Gateway.
- **API Gateway 404** : La Gateway MVC Spring Cloud (`spring-cloud-starter-gateway-server-webmvc`) a été correctement configurée avec l'ajout de la dépendance manquante `spring-cloud-starter-loadbalancer` pour la résolution `lb://` via Eureka. La propriété `spring.cloud.gateway.server.webmvc.routes` est maintenant fonctionnelle et route parfaitement les requêtes.
- **Système d'Audit Centralisé (JPA Auditing)** : Inspiré du projet `gbatcar-api` de l'utilisateur, un module `common-lib` a été créé pour encapsuler la logique d'audit Hibernate. Toutes les entités des 13 microservices héritent désormais de `AuditableEntity` pour tracer automatiquement `createdBy`, `createdAt`, `updatedBy` et `updatedAt` via l'injection du contexte de sécurité Spring (`SecurityAuditorAware`).

### 🚀 Front-End (Angular - demo1)
- **KYC Service (Interface Utilisateur)** : Création d'une interface KYC complète de niveau international.
  - *Personnes Morales (KYB)* : Listes et formulaires pour l'enrôlement B2B avec RCCM/UBO.
  - *Détails Client Avancés* : Utilisation d'onglets pour séparer l'Identité, les Documents (avec Liveness score), la Conformité et l'Audit Trail.
  - *Conformité & AML* : Dashboard de détection sur les listes de sanctions (ONU/OFAC) et PPE.
  - *Paramétrage* : Écran de configuration des règles de risque et d'approbation automatique.
- **Compte Service (Gestion des Soldes & Coffre-fort - Standard International)** :
  - *Dashboard Liquidité* : Suivi en temps réel des dépôts/retraits et répartition par types de comptes (Courant, Épargne, Tontine) avec des graphiques ApexCharts.
  - *Gestion des Plafonds (Conformité)* : Interface détaillée par compte affichant des barres de progression pour bloquer visuellement les comptes (ex: Tier 1) approchant de leurs limites réglementaires BCEAO.
  - *Opérations Guichet* : Formulaire de dépôt/retrait sécurisé avec validation par Code PIN pour les agents bancaires.
  - *Multi-Devises (Forex)* : Gestion des taux de change (USD, EUR, GBP) et simulateur de conversion.
  - *Gel & Saisies Légales* : Application de saisies-arrêts et ATD sur des montants spécifiques sans bloquer l'intégralité du compte.
  - *Comptes Dormants* : Suivi des comptes inactifs et gestion de la déshérence pour transfert BCEAO.
  - *Paramètres* : Interface d'administration pour fixer les taux de rémunération de l'épargne et définir dynamiquement les plafonds KYC Tier 1/2/3.
- **Credit Service (Octroi & Recouvrement & Conformité)** :
  - *Dashboard Risque* : KPIs du portefeuille, suivi du taux NPL (Non-Performing Loans) et graphiques ApexCharts.
  - *Moteur de Scoring* : Interface pour paramétrer les pondérations (Flux Financiers, Caution Morale, Comportement Mobile) et les règles d'approbation automatique.
  - *Origination* : Traitement des demandes de crédit avec affichage du score et recommandation de l'IA.
  - *Échéancier* : Tableau d'amortissement détaillé pour chaque prêt avec gestion des contrats PDF.
  - *Recouvrement (Collections)* : Suivi des impayés classés par gravité (>30j, >90j) avec alertes de conformité Zéro Frais Caché.
  - *Simulateur de Prêt* : Générateur d'amortissement prévisionnel (Mensualités constantes).
  - *Garanties (Collatéral)* : Registre pour nantissements, hypothèques et Cautions Solidaires.
  - *Restructuration* : Refinancement des prêts NPL (allongement de durée, modification taux).
  - *Centrale des Risques (BIC)* : Interface de déclaration mensuelle à destination de la Banque Centrale (ex: BCEAO).
- **Cartes & Moyens de Paiement (Nouveau Module 3)** :
  - *Tableau de Bord* : KPIs sur l'émission des cartes et la volumétrie des transactions avec monitoring PCI-DSS (VisaNet, Mastercard).
  - *Cartes Virtuelles (VCC)* : Interface ultra-moderne pour générer des cartes éphémères (usage unique/multiple) pour les paiements web sécurisés.
  - *Détail & Tokenisation* : Affichage premium de la carte avec possibilité de révéler de façon sécurisée le Numéro complet (PAN) et le CVV.
  - *Plafonds & Sécurité* : Sliders dynamiques pour ajuster les limites journalières/hebdomadaires, et activation à la demande du paiement sans contact, en ligne ou retraits GAB.
  - *Opposition* : Boutons d'urgence pour le Gel temporaire ou l'Opposition définitive.
- **Communauté & Groupes (Inclusion Sociale - Modules 8 & 9)** :
  - *Caution Morale* : Annuaire des référents communautaires avec suivi de leur Score de Réputation (impacté par le comportement de leurs filleuls).
  - *Tontine Digitale (Crédit de Groupe)* : Gestion de groupes solidaires (3-8 membres) avec validation par les pairs et suivi de la "Performance Collective".
  - *Transparence (Module 7)* : Ajout d'un "Registre Zéro Frais Caché" dans le détail des crédits pour justifier chaque prélèvement en langage clair.

### 7. Phase Actuelle (Extension Opérations Internationales) - *[Terminée]*
- L'utilisateur a demandé d'élargir le microservice Opérations pour intégrer parfaitement la **dimension internationale** et toutes les subtilités du cahier des charges.
- **Ajouts architecturaux majeurs** (livrés) :
  - `Transferts Internationaux` : Gestion des mandats Ria, Western Union, SWIFT (Diaspora).
  - `Rapprochement Bancaire` : Outil de réconciliation automatique entre le ledger AGIR et les logs BCEAO/Opérateurs.
  - `Passerelle USSD & SMS` : Monitoring de la connectivité `*144#` pour l'inclusion rurale.
  - `Transparence Tarifaire (Module 7)` : Back-office de gestion du "Zéro Frais Caché".

### 8. Phase Actuelle (Réseau & Franchises - Agents Bancaires) - *[Terminée & Étendue à l'International]*
- **Objectif** : Implémenter le Volet 5 du cahier des charges pour créer un réseau décentralisé de points de service (boutiquiers, pharmacies).
- **Réalisations** :
  - `Franchises Dashboard` : Supervision du réseau et des alertes de trésorerie.
  - `Annuaire & Cartographie` : Suivi des agents et des "zones blanches" rurales.
  - `Commissions` : Calcul des paiements avec le bonus de qualité de recouvrement.
  - `Formation & Audit` : Suivi de la certification E-learning obligatoire avant activation et détection anti-blanchiment.
- **Extension Internationale (Nouveau)** :
  - `Master Agents` : Ajout de la gestion hiérarchique pour les super-agents transfrontaliers.
  - `Change Forex` : Module pour les agents frontaliers permettant de gérer les devises hors zone CFA (Cedis, Franc Guinéen).
  - `Parc TPE (mPOS)` : Inventaire logistique des terminaux biométriques.
- **Statut** : Le module Réseau est terminé.

### 9. Phase Actuelle (Pilotage, Conformité Internationale & Impact) - *[Terminée]*
- **Objectif** : Implémenter le dernier volet de la plateforme pour la Direction Générale et la Conformité internationale.
- **Réalisations** :
  - `Impact Social` : Dashboard des KPIs d'inclusion financière (Femmes, monde rural).
  - `Conformité LBC/FT` : Suivi des alertes CENTIF et déclarations BCEAO.
  - `Filiales & Agences` : Déploiement international.
  - `Trésorerie ALM` : Gestion des liquidités.
  - `Comptabilité (Ledger)` : Grand livre et balance.
  - `Habilitations (RBAC)` : Gestion des rôles.
  - `Paramètres Globaux` : Taux directeurs et plafonds KYC.
  - `Audit Trail` : Journalisation complète.
- **Statut** : Ce module est terminé. **Le projet Frontend (Interface) d'AGIR Finance est officiellement COMPLET et exhaustif à 100% par rapport au cahier des charges et sa dimension internationale.**

### 📱 Application Mobile (Flutter - mobile1)
- **Module Épargne & Tontine** :
  - *Épargne Individuelle* : Interface premium pour la création et le suivi de comptes d'épargne avec des objectifs personnalisés et un moteur de sélection d'icônes dynamiques basé sur des mots clés.
  - *Tontine (Épargne Collaborative)* : Nouvelles interfaces complètes. Accueil (`tontine_home`), Création de tontine (`tontine_create`) avec formulaire dynamique et partage de code d'invitation, écran pour Rejoindre (`tontine_join`) avec vérification du code secret, et le Tableau de Bord de la tontine (`tontine_details`) affichant la cagnotte, le tour en cours et le statut de paiement des membres.
- **Module Crédit (Prêt Solidaire & Zéro Frais)** :
  - *Onboarding Prêt* : Parcours de demande en 5 étapes (`loan_welcome`, `loan_group`, `loan_guarantor`, `loan_dossier`, `loan_pin`) intégrant parfaitement l'esprit Equity Bank (groupe solidaire, caution morale, signature électronique par PIN).
  - *Dashboard Mes Prêts* : Interface (`mes_prets_screen`) de suivi d'un crédit actif avec mise en évidence des principes fondamentaux : "0 FCFA de frais de dossier", affichage visuel du "Groupe Solidaire" (et des retards éventuels), et rappel de la "Caution Morale".

