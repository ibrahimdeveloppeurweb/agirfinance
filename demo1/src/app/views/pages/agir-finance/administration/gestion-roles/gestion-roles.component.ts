import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-gestion-roles',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './gestion-roles.component.html',
  styleUrls: ['./gestion-roles.component.scss']
})
export class GestionRolesComponent implements OnInit {

  roles = [
    { id: 1, nom: 'Super Admin', description: 'Accès total au système, y compris la configuration globale.', users: 3 },
    { id: 2, nom: 'Directeur Risque', description: 'Accès aux dashboards de risque, approbation des crédits de niveau D.', users: 12 },
    { id: 3, nom: 'Agent Crédit', description: 'Création et évaluation initiale des dossiers de crédit.', users: 85 },
    { id: 4, nom: 'Compliance Officer', description: 'Revue des alertes LBC/FT et KYC.', users: 5 },
    { id: 5, nom: 'Guichetier', description: 'Opérations de caisse quotidiennes (dépôts, retraits).', users: 120 }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
