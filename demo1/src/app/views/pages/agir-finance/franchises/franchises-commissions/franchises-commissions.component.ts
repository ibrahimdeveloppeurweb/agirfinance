import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-franchises-commissions',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './franchises-commissions.component.html',
  styleUrls: ['./franchises-commissions.component.scss']
})
export class FranchisesCommissionsComponent implements OnInit {

  // Simulateur de commission
  volumeDernierMois = 5000000;
  tauxDeBase = 0.5; // 0.5%
  bonusRemboursement = 0.2; // +0.2% si bons payeurs
  
  commissionCalculee = 0;

  agentsCommissions = [
    { nom: 'Boutique Diallo', base: 62500, bonus: 25000, total: 87500, statut: 'Payé' },
    { nom: 'Pharmacie Santé', base: 49000, bonus: 19600, total: 68600, statut: 'En attente' },
    { nom: 'Coopérative CAK', base: 41000, bonus: 0, total: 41000, statut: 'En attente' } // Pas de bonus car mauvais payeurs
  ];

  constructor() { }

  ngOnInit(): void {
    this.calculer();
  }

  calculer() {
    this.commissionCalculee = (this.volumeDernierMois * (this.tauxDeBase + this.bonusRemboursement)) / 100;
  }

}
