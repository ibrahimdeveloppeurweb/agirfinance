import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-gestion-agences',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './gestion-agences.component.html',
  styleUrls: ['./gestion-agences.component.scss']
})
export class GestionAgencesComponent implements OnInit {

  agences = [
    { code: 'AG-HQ', nom: 'Siège Social (Abidjan)', type: 'Siège', region: 'Côte d\'Ivoire', statut: 'Opérationnel', ca: '12M USD' },
    { code: 'AG-MALI', nom: 'Filiale Mali', type: 'Filiale', region: 'Mali', statut: 'Opérationnel', ca: '4.5M USD' },
    { code: 'AG-BURKINA', nom: 'Filiale Burkina Faso', type: 'Filiale', region: 'Burkina Faso', statut: 'En déploiement', ca: '-' },
    { code: 'AG-SENEGAL', nom: 'Filiale Sénégal', type: 'Filiale', region: 'Sénégal', statut: 'Agrément en cours', ca: '-' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
