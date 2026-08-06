import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-credit-garanties',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './credit-garanties.component.html'
})
export class CreditGarantiesComponent implements OnInit {

  garanties = [
    { ref: 'GAR-105', type: 'Caution Solidaire (Groupe)', client: 'Coopérative Agnéby', valeur: 'Couverture 100%', creditLie: 'CRD-2026-901', statut: 'Active' },
    { ref: 'GAR-102', type: 'Nantissement Véhicule', client: 'Transport Koffi', valeur: '3 500 000 FCFA', creditLie: 'CRD-2025-089', statut: 'Active' },
    { ref: 'GAR-098', type: 'Hypothèque Immobilière', client: 'SADIA SARL', valeur: '15 000 000 FCFA', creditLie: 'CRD-2024-550', statut: 'En Réalisation (Saisie)' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
