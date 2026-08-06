import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-credit-recouvrement',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './credit-recouvrement.component.html'
})
export class CreditRecouvrementComponent implements OnInit {

  nplList = [
    { ref: 'CRD-2025-104', client: 'Bamba Kady', montant: '120 000 FCFA', joursRetard: 45, phase: 'Relance Amiable', statut: 'NPL > 30j' },
    { ref: 'CRD-2025-089', client: 'Transport Koffi', montant: '1 500 000 FCFA', joursRetard: 95, phase: 'Pré-Contentieux', statut: 'NPL > 90j' },
    { ref: 'CRD-2024-550', client: 'Diaby Ibrahim', montant: '300 000 FCFA', joursRetard: 150, phase: 'Saisie / Contentieux', statut: 'Défaut Sévère' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
