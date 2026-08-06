import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-conformite-reglementaire',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './conformite-reglementaire.component.html',
  styleUrls: ['./conformite-reglementaire.component.scss']
})
export class ConformiteReglementaireComponent implements OnInit {

  declarations = [
    { id: 'DEC-001', type: 'Déclaration Soupçon LBC/FT', cible: 'CENTIF-CI', statut: 'Envoyé', date: '12/07/2026' },
    { id: 'DEC-002', type: 'Reporting Taux d\'Usure', cible: 'BCEAO', statut: 'Validé', date: '01/07/2026' },
    { id: 'DEC-003', type: 'Respect ARTCI (Data Privacy)', cible: 'ARTCI', statut: 'En attente', date: '-' },
    { id: 'DEC-004', type: 'Bilan Groupe Solidaire', cible: 'BCEAO', statut: 'Envoyé', date: '30/06/2026' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
