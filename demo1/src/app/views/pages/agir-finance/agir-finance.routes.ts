import { Routes } from '@angular/router';

// KYC Components
import { KycListComponent } from './kyc/kyc-list/kyc-list.component';
import { KycFormComponent } from './kyc/kyc-form/kyc-form.component';
import { KycDetailComponent } from './kyc/kyc-detail/kyc-detail.component';
import { KycDashboardComponent } from './kyc/kyc-dashboard/kyc-dashboard.component';
import { KycBusinessListComponent } from './kyc/kyc-business-list/kyc-business-list.component';
import { KycBusinessFormComponent } from './kyc/kyc-business-form/kyc-business-form.component';
import { KycAmlAlertsComponent } from './kyc/kyc-aml-alerts/kyc-aml-alerts.component';
import { KycSettingsComponent } from './kyc/kyc-settings/kyc-settings.component';

// Compte Components
import { CompteDashboardComponent } from './compte/compte-dashboard/compte-dashboard.component';
import { CompteListComponent } from './compte/compte-list/compte-list.component';
import { CompteDetailComponent } from './compte/compte-detail/compte-detail.component';
import { CompteOperationsComponent } from './compte/compte-operations/compte-operations.component';
import { CompteDevisesComponent } from './compte/compte-devises/compte-devises.component';
import { CompteGelComponent } from './compte/compte-gel/compte-gel.component';
import { CompteDormantsComponent } from './compte/compte-dormants/compte-dormants.component';
import { CompteParametresComponent } from './compte/compte-parametres/compte-parametres.component';

// Credit Components
import { CreditDashboardComponent } from './credit/credit-dashboard/credit-dashboard.component';
import { CreditDemandesComponent } from './credit/credit-demandes/credit-demandes.component';
import { CreditFormComponent } from './credit/credit-form/credit-form.component';
import { CreditAnalyseComponent } from './credit/credit-analyse/credit-analyse.component';
import { CreditDetailComponent } from './credit/credit-detail/credit-detail.component';
import { CreditScoringComponent } from './credit/credit-scoring/credit-scoring.component';
import { CreditRecouvrementComponent } from './credit/credit-recouvrement/credit-recouvrement.component';
import { CreditSimulateurComponent } from './credit/credit-simulateur/credit-simulateur.component';
import { CreditGarantiesComponent } from './credit/credit-garanties/credit-garanties.component';
import { CreditRestructurationComponent } from './credit/credit-restructuration/credit-restructuration.component';
import { CreditBureauComponent } from './credit/credit-bureau/credit-bureau.component';

// Groupe Solidaire (Caution & Tontine) Components
import { CautionAnnuaireComponent } from './groupe-solidaire/caution-annuaire/caution-annuaire.component';
import { CautionDashboardComponent } from './groupe-solidaire/caution-dashboard/caution-dashboard.component';
import { CautionEnrolComponent } from './groupe-solidaire/caution-enrol/caution-enrol.component'; 
import { TontineGroupesComponent } from './groupe-solidaire/tontine-groupes/tontine-groupes.component';
import { TontineDetailComponent } from './groupe-solidaire/tontine-detail/tontine-detail.component';

// Operations Components
import { OperationsDashboardComponent } from './operations/operations-dashboard/operations-dashboard.component';
import { VirementsListComponent } from './operations/virements-list/virements-list.component';
import { MobileMoneyOperationsComponent } from './operations/mobile-money-operations/mobile-money-operations.component';
import { OperationsHistoriqueComponent } from './operations/operations-historique/operations-historique.component';
import { TransfertsInternationauxComponent } from './operations/transferts-internationaux/transferts-internationaux.component';
import { RapprochementComponent } from './operations/rapprochement/rapprochement.component';
import { PasserelleUssdComponent } from './operations/passerelle-ussd/passerelle-ussd.component';
import { TransparenceTarifsComponent } from './operations/transparence-tarifs/transparence-tarifs.component';
import { OperationsDetailComponent } from './operations/operations-detail/operations-detail.component';

// Franchises & Agents Bancaires
import { FranchisesDashboardComponent } from './franchises/franchises-dashboard/franchises-dashboard.component';
import { FranchisesListComponent } from './franchises/franchises-list/franchises-list.component';
import { FranchisesMapComponent } from './franchises/franchises-map/franchises-map.component';
import { FranchisesCommissionsComponent } from './franchises/franchises-commissions/franchises-commissions.component';
import { FranchisesFormationComponent } from './franchises/franchises-formation/franchises-formation.component';
import { FranchisesAuditComponent } from './franchises/franchises-audit/franchises-audit.component';
import { FranchisesMasterComponent } from './franchises/franchises-master/franchises-master.component';
import { FranchisesForexComponent } from './franchises/franchises-forex/franchises-forex.component';
import { FranchisesEquipementsComponent } from './franchises/franchises-equipements/franchises-equipements.component';
import { FranchisesFormComponent } from './franchises/franchises-form/franchises-form.component';
import { FranchisesDetailComponent } from './franchises/franchises-detail/franchises-detail.component';
import { FranchisesMasterFormComponent } from './franchises/franchises-master-form/franchises-master-form.component';
import { FranchisesMasterDetailComponent } from './franchises/franchises-master-detail/franchises-master-detail.component';
import { FranchisesMasterFloatComponent } from './franchises/franchises-master-float/franchises-master-float.component';

import { ComptabiliteLedgerComponent } from './administration/comptabilite-ledger/comptabilite-ledger.component';
import { GestionUtilisateursComponent } from './administration/gestion-utilisateurs/gestion-utilisateurs.component';
import { GestionRolesComponent } from './administration/gestion-roles/gestion-roles.component';
import { UtilisateurFormComponent } from './administration/utilisateur-form/utilisateur-form.component';
import { UtilisateurDetailComponent } from './administration/utilisateur-detail/utilisateur-detail.component';
import { ParametresGlobauxComponent } from './administration/parametres-globaux/parametres-globaux.component';
import { AuditTrailComponent } from './administration/audit-trail/audit-trail.component';

// Impact & International
import { ImpactSocialComponent } from './administration/impact-social/impact-social.component';
import { ConformiteReglementaireComponent } from './administration/conformite-reglementaire/conformite-reglementaire.component';
import { GestionAgencesComponent } from './administration/gestion-agences/gestion-agences.component';
import { TresorerieAlmComponent } from './administration/tresorerie-alm/tresorerie-alm.component';

// Notifications
import { NotificationsDashboardComponent } from './notifications/notifications-dashboard/notifications-dashboard.component';
import { NotificationsTemplatesComponent } from './notifications/notifications-templates/notifications-templates.component';
import { NotificationsLogsComponent } from './notifications/notifications-logs/notifications-logs.component';

// Contrats (GED)
import { ContratsDashboardComponent } from './contrats/contrats-dashboard/contrats-dashboard.component';
import { ContratsTemplatesComponent } from './contrats/contrats-templates/contrats-templates.component';
import { ContratsCreateComponent } from './contrats/contrats-create/contrats-create.component';

export default [
  { path: '', redirectTo: 'kyc/dashboard', pathMatch: 'full' },
  {
    path: 'kyc',
    children: [
      { path: 'dashboard', component: KycDashboardComponent, title: 'Tableau de bord KYC' },
      { path: 'list', component: KycListComponent, title: 'Particuliers (B2C)' },
      { path: 'new', component: KycFormComponent, title: 'Nouveau Particulier' },
      { path: 'edit/:id', component: KycFormComponent, title: 'Modifier Particulier' },
      { path: 'detail/:id', component: KycDetailComponent, title: 'Détails Client' },
      { path: 'business', component: KycBusinessListComponent, title: 'Entreprises (B2B)' },
      { path: 'business/new', component: KycBusinessFormComponent, title: 'Nouvelle Entreprise' },
      { path: 'aml-alerts', component: KycAmlAlertsComponent, title: 'Alertes AML & Sanctions' },
      { path: 'settings', component: KycSettingsComponent, title: 'Paramètres KYC' }
    ]
  },
  {
    path: 'compte',
    children: [
      { path: 'dashboard', component: CompteDashboardComponent, title: 'Tableau de bord Comptes' },
      { path: 'list', component: CompteListComponent, title: 'Liste des Comptes' },
      { path: 'detail/:id', component: CompteDetailComponent, title: 'Détail du Compte' },
      { path: 'operations', component: CompteOperationsComponent, title: 'Opérations Manuelles' },
      { path: 'devises', component: CompteDevisesComponent, title: 'Multi-Devises & Change' },
      { path: 'gel', component: CompteGelComponent, title: 'Saisies-Arrêts & Gel' },
      { path: 'dormants', component: CompteDormantsComponent, title: 'Comptes en Déshérence' },
      { path: 'parametres', component: CompteParametresComponent, title: 'Paramètres & Intérêts' }
    ]
  },
  {
    path: 'credit',
    children: [
      { path: 'dashboard', component: CreditDashboardComponent, title: 'Tableau de bord Crédits' },
      { path: 'demandes', component: CreditDemandesComponent, title: 'Demandes de Crédit' },
      { path: 'new', component: CreditFormComponent, title: 'Nouvelle Demande de Crédit' },
      { path: 'analyse/:id', component: CreditAnalyseComponent, title: 'Analyse et Décision' },
      { path: 'detail/:id', component: CreditDetailComponent, title: 'Détail du Crédit' },
      { path: 'scoring', component: CreditScoringComponent, title: 'Moteur de Scoring' },
      { path: 'recouvrement', component: CreditRecouvrementComponent, title: 'Recouvrement & NPL' },
      { path: 'simulateur', component: CreditSimulateurComponent, title: 'Simulateur de Prêt' },
      { path: 'garanties', component: CreditGarantiesComponent, title: 'Garanties & Sûretés' },
      { path: 'restructuration', component: CreditRestructurationComponent, title: 'Restructuration de Dette' },
      { path: 'bureau', component: CreditBureauComponent, title: 'Centrale des Risques BIC' }
    ]
  },
  {
    path: 'groupe',
    children: [
      { path: 'caution', component: CautionAnnuaireComponent, title: 'Annuaire des Référents' },
      { path: 'caution/enrol', component: CautionEnrolComponent, title: 'Enrôler un Référent' },
      { path: 'caution/:id', component: CautionDashboardComponent, title: 'Tableau de bord Référent' },
      { path: 'tontine', component: TontineGroupesComponent, title: 'Groupes Solidaires (Tontine)' },
      { path: 'tontine/:id', component: TontineDetailComponent, title: 'Détail Tontine - AGIR Finance' }
    ]
  },
  {
    path: 'operations',
    children: [
      { path: 'dashboard', component: OperationsDashboardComponent, title: 'Tableau de Bord Flux' },
      { path: 'virements', component: VirementsListComponent, title: 'Virements locaux' },
      { path: 'mobile-money', component: MobileMoneyOperationsComponent, title: 'Mobile Money' },
      { path: 'transferts-internationaux', component: TransfertsInternationauxComponent, title: 'Transferts Internationaux' },
      { path: 'rapprochement', component: RapprochementComponent, title: 'Rapprochement Bancaire' },
      { path: 'passerelle-ussd', component: PasserelleUssdComponent, title: 'Passerelle USSD & SMS' },
      { path: 'transparence-tarifs', component: TransparenceTarifsComponent, title: 'Transparence Tarifaire' },
      { path: 'historique', component: OperationsHistoriqueComponent, title: 'Historique & Ledger' },
      { path: 'detail/:id', component: OperationsDetailComponent, title: 'Détail Opération' }
    ]
  },
  {
    path: 'cartes',
    children: [
      { path: 'dashboard', loadComponent: () => import('./cartes/cartes-dashboard/cartes-dashboard.component').then(c => c.CartesDashboardComponent), title: 'Tableau de Bord Cartes' },
      { path: 'list', loadComponent: () => import('./cartes/cartes-list/cartes-list.component').then(c => c.CartesListComponent), title: 'Liste des Cartes' },
      { path: 'detail/:id', loadComponent: () => import('./cartes/cartes-detail/cartes-detail.component').then(c => c.CartesDetailComponent), title: 'Détails de la Carte' },
      { path: 'plafonds', loadComponent: () => import('./cartes/cartes-plafonds/cartes-plafonds.component').then(c => c.CartesPlafondsComponent), title: 'Gestion des Plafonds' },
      { path: 'virtuelles', loadComponent: () => import('./cartes/cartes-virtuelles/cartes-virtuelles.component').then(c => c.CartesVirtuellesComponent), title: 'Cartes Virtuelles (VCC)' },
      { path: 'blocage', loadComponent: () => import('./cartes/cartes-blocage/cartes-blocage.component').then(c => c.CartesBlocageComponent), title: 'Blocage & Opposition' }
    ]
  },
  {
    path: 'franchises',
    children: [
      { path: 'dashboard', component: FranchisesDashboardComponent, title: 'Tableau de bord Agents' },
      { path: 'list', component: FranchisesListComponent, title: 'Annuaire des Franchisés' },
      { path: 'new', component: FranchisesFormComponent, title: 'Ajouter un Agent' },
      { path: 'edit/:id', component: FranchisesFormComponent, title: 'Modifier un Agent' },
      { path: 'detail/:id', component: FranchisesDetailComponent, title: 'Gérer un Agent' },
      { path: 'master', component: FranchisesMasterComponent, title: 'Hiérarchie Master Agents' },
      { path: 'master/new', component: FranchisesMasterFormComponent, title: 'Agréer un Master Agent' },
      { path: 'master/detail/:id', component: FranchisesMasterDetailComponent, title: 'Gérer le Master Agent' },
      { path: 'master/float/:id', component: FranchisesMasterFloatComponent, title: 'Approvisionner Master Agent' },
      { path: 'forex', component: FranchisesForexComponent, title: 'Change & Devises (Forex)' },
      { path: 'equipements', component: FranchisesEquipementsComponent, title: 'Parc TPE & Équipements' },
      { path: 'map', component: FranchisesMapComponent, title: 'Cartographie des Agents' },
      { path: 'commissions', component: FranchisesCommissionsComponent, title: 'Commissions & Performances' },
      { path: 'formation', component: FranchisesFormationComponent, title: 'Onboarding & Formation' },
      { path: 'audit', component: FranchisesAuditComponent, title: 'Audits & Conformité' }
    ]
  },
  {
    path: 'administration',
    children: [
      { path: 'ledger', component: ComptabiliteLedgerComponent, title: 'Grand Livre & Balance' },
      { path: 'utilisateurs', component: GestionUtilisateursComponent, title: 'Habilitations & Rôles (RBAC)' },
      { path: 'utilisateurs/new', component: UtilisateurFormComponent, title: 'Nouvel Utilisateur' },
      { path: 'utilisateurs/detail/:id', component: UtilisateurDetailComponent, title: 'Détails Utilisateur' },
      { path: 'utilisateurs/edit/:id', component: UtilisateurFormComponent, title: 'Modifier les Droits' },
      { path: 'roles', component: GestionRolesComponent, title: 'Gestion des Rôles' },
      { path: 'parametres', component: ParametresGlobauxComponent, title: 'Paramètres Globaux' },
      { path: 'audit', component: AuditTrailComponent, title: 'Journal d\'Audit' },
      { path: 'impact', component: ImpactSocialComponent, title: 'Tableau de bord d\'Impact Social' },
      { path: 'conformite', component: ConformiteReglementaireComponent, title: 'Conformité LBC/FT' },
      { path: 'agences', component: GestionAgencesComponent, title: 'Gestion des Filiales & Agences' },
      { path: 'tresorerie', component: TresorerieAlmComponent, title: 'Trésorerie Centrale (ALM)' }
    ]
  },
  {
    path: 'notifications',
    children: [
      { path: 'dashboard', component: NotificationsDashboardComponent, title: 'Tableau de bord SMS/Push' },
      { path: 'templates', component: NotificationsTemplatesComponent, title: 'Modèles de Messages' },
      { path: 'logs', component: NotificationsLogsComponent, title: 'Historique des Envois' }
    ]
  },
  {
    path: 'contrats',
    children: [
      { path: 'dashboard', component: ContratsDashboardComponent, title: 'Suivi des Signatures (GED)' },
      { path: 'templates', component: ContratsTemplatesComponent, title: 'Modèles de Contrats' },
      { path: 'create', component: ContratsCreateComponent, title: 'Générer un Nouveau Contrat' }
    ]
  }
] as Routes;
