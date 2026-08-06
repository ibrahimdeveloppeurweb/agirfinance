import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-gestion-utilisateurs',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './gestion-utilisateurs.component.html',
  styleUrls: ['./gestion-utilisateurs.component.scss']
})
export class GestionUtilisateursComponent implements OnInit {

  users = [
    { id: 'USR-101', nom: 'Koffi', prenom: 'Awa', email: 'a.koffi@agirfinance.ci', role: 'Directeur Risque', agence: 'Siège', statut: 'Actif' },
    { id: 'USR-102', nom: 'Bamba', prenom: 'Moussa', email: 'm.bamba@agirfinance.ci', role: 'Agent Crédit', agence: 'Agence Plateau', statut: 'Actif' },
    { id: 'USR-105', nom: 'Sylla', prenom: 'Fanta', email: 'f.sylla@agirfinance.ci', role: 'Compliance Officer', agence: 'Siège', statut: 'Actif' },
    { id: 'USR-110', nom: 'Ouattara', prenom: 'Seydou', email: 's.ouattara@agirfinance.ci', role: 'Guichetier', agence: 'Agence Yopougon', statut: 'Inactif' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  suspendre(user: any) {
    if (confirm(`Êtes-vous sûr de vouloir suspendre l'accès de ${user.nom} ${user.prenom} ?`)) {
      user.statut = 'Inactif';
    }
  }

}
