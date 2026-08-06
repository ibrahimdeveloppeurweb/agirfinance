import { MenuItem } from './menu.model';

export const MENU: MenuItem[] = [
  {
    label: 'Main',
    isTitle: true
  },
  {
    label: 'Dashboard',
    icon: 'home',
    link: '/dashboard'
  },
  {
    label: 'AGIR Finance',
    isTitle: true
  },
  {
    label: 'Clients KYC',
    icon: 'users',
    subItems: [
      {
        label: 'Tableau de bord',
        link: '/agir-finance/kyc/dashboard',
      },
      {
        label: 'Particuliers (B2C)',
        link: '/agir-finance/kyc/list',
      },
      {
        label: 'Entreprises (B2B)',
        link: '/agir-finance/kyc/business'
      },
      {
        label: 'Alertes AML',
        link: '/agir-finance/kyc/aml-alerts'
      },
      {
        label: 'Paramètres',
        link: '/agir-finance/kyc/settings'
      }
    ]
  },
  {
    label: 'Comptes & Soldes',
    icon: 'credit-card',
    subItems: [
      {
        label: 'Vue globale',
        link: '/agir-finance/compte/dashboard',
      },
      {
        label: 'Liste des Comptes',
        link: '/agir-finance/compte/list',
      },
      {
        label: 'Opérations Manuelles',
        link: '/agir-finance/compte/operations'
      },
      {
        label: 'Devises & Change',
        link: '/agir-finance/compte/devises'
      },
      {
        label: 'Gel & Saisies',
        link: '/agir-finance/compte/gel'
      },
      {
        label: 'Comptes Dormants',
        link: '/agir-finance/compte/dormants'
      },
      {
        label: 'Paramètres',
        link: '/agir-finance/compte/parametres'
      }
    ]
  },
  {
    label: 'Crédits & Financements',
    icon: 'briefcase',
    subItems: [
      {
        label: 'Vue globale (Portefeuille)',
        link: '/agir-finance/credit/dashboard',
      },
      {
        label: 'Demandes & Octroi',
        link: '/agir-finance/credit/demandes',
      },
      {
        label: 'Simulateur de Prêt',
        link: '/agir-finance/credit/simulateur'
      },
      {
        label: 'Moteur de Scoring',
        link: '/agir-finance/credit/scoring'
      },
      {
        label: 'Garanties & Sûretés',
        link: '/agir-finance/credit/garanties'
      },
      {
        label: 'Recouvrement (NPL)',
        link: '/agir-finance/credit/recouvrement'
      },
      {
        label: 'Restructuration Dette',
        link: '/agir-finance/credit/restructuration'
      },
      { label: 'Déclaration BIC', link: '/agir-finance/credit/bureau' }
    ]
  },
  {
    label: 'Communauté & Groupes',
    icon: 'users',
    subItems: [
      { label: 'Annuaire des Référents', link: '/agir-finance/groupe/caution' },
      { label: 'Tontines (Solidaires)', link: '/agir-finance/groupe/tontine' }
    ]
  },
  {
    label: 'Cartes & Moyens de Paiement',
    icon: 'credit-card',
    subItems: [
      { label: 'Vue globale', link: '/agir-finance/cartes/dashboard' },
      { label: 'Liste des Cartes', link: '/agir-finance/cartes/list' },
      { label: 'Cartes Virtuelles (VCC)', link: '/agir-finance/cartes/virtuelles' },
      { label: 'Gestion des Plafonds', link: '/agir-finance/cartes/plafonds' },
      { label: 'Opposition & Blocage', link: '/agir-finance/cartes/blocage' }
    ]
  },
  {
    label: 'Opérations & Flux',
    icon: 'repeat',
    subItems: [
      { label: 'Tableau de bord Flux', link: '/agir-finance/operations/dashboard' },
      { label: 'Virements locaux', link: '/agir-finance/operations/virements' },
      { label: 'Mobile Money', link: '/agir-finance/operations/mobile-money' },
      { label: 'Transferts Internationaux', link: '/agir-finance/operations/transferts-internationaux' },
      { label: 'Rapprochement Bancaire', link: '/agir-finance/operations/rapprochement' },
      { label: 'Passerelle USSD & SMS', link: '/agir-finance/operations/passerelle-ussd' },
      { label: 'Transparence Tarifaire', link: '/agir-finance/operations/transparence-tarifs' },
      { label: 'Historique & Ledger', link: '/agir-finance/operations/historique' }
    ]
  },
  {
    label: 'Réseau & Franchises',
    icon: 'map-pin',
    subItems: [
      { label: 'Tableau de bord Agents', link: '/agir-finance/franchises/dashboard' },
      { label: 'Annuaire des Franchisés', link: '/agir-finance/franchises/list' },
      { label: 'Hiérarchie Master Agents', link: '/agir-finance/franchises/master' },
      { label: 'Change & Devises (Forex)', link: '/agir-finance/franchises/forex' },
      { label: 'Parc TPE & Équipements', link: '/agir-finance/franchises/equipements' },
      { label: 'Cartographie', link: '/agir-finance/franchises/map' },
      { label: 'Commissions', link: '/agir-finance/franchises/commissions' },
      { label: 'Onboarding & Formation', link: '/agir-finance/franchises/formation' },
      { label: 'Audits & Conformité', link: '/agir-finance/franchises/audit' }
    ]
  },
  {
    label: 'Pilotage & Administration',
    isTitle: true
  },
  {
    label: 'Impact Social & Inclusion',
    icon: 'heart',
    link: '/agir-finance/administration/impact',
  },
  {
    label: 'Conformité (LBC/FT)',
    icon: 'check-circle',
    link: '/agir-finance/administration/conformite',
  },
  {
    label: 'Réseau International',
    icon: 'globe',
    subItems: [
      {
        label: 'Filiales & Agences',
        link: '/agir-finance/administration/agences',
      },
      {
        label: 'Trésorerie Centrale (ALM)',
        link: '/agir-finance/administration/tresorerie',
      }
    ]
  },
  {
    label: 'Sécurité Globale',
    icon: 'shield',
    subItems: [
      {
        label: 'Journal d\'Audit',
        link: '/agir-finance/administration/audit',
      },
      {
        label: 'Habilitations (RBAC)',
        link: '/agir-finance/administration/utilisateurs'
      }
    ]
  },
  {
    label: 'Comptabilité',
    icon: 'briefcase',
    link: '/agir-finance/administration/ledger',
  },
  {
    label: 'GED & Contrats',
    icon: 'file-text',
    subItems: [
      { label: 'Suivi des Signatures', link: '/agir-finance/contrats/dashboard' },
      { label: 'Modèles de Contrats', link: '/agir-finance/contrats/templates' }
    ]
  },
  {
    label: 'Communications (SMS/Push)',
    icon: 'message-square',
    subItems: [
      { label: 'Tableau de bord Envois', link: '/agir-finance/notifications/dashboard' },
      { label: 'Modèles de Messages', link: '/agir-finance/notifications/templates' },
      { label: 'Historique & Logs', link: '/agir-finance/notifications/logs' }
    ]
  },
  {
    label: 'Paramètres Globaux',
    icon: 'settings',
    link: '/agir-finance/administration/parametres',
  }
];
