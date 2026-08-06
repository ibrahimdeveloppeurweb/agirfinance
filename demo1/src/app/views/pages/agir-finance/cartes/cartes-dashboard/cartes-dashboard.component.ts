import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-cartes-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './cartes-dashboard.component.html',
  styleUrls: ['./cartes-dashboard.component.scss']
})
export class CartesDashboardComponent implements OnInit {

  kpis = [
    { titre: 'Cartes Physiques Actives', valeur: '14,250', variation: '+12% (30j)', isPositive: true, borderColor: '#6c757d', textColor: '' },
    { titre: 'Cartes Virtuelles (VCC)', valeur: '8,420', variation: '+45% (30j)', isPositive: true, borderColor: '#2ecc71', textColor: 'text-success' },
    { titre: 'Volume Transactions (30j)', valeur: '1.2M XOF', variation: '+5%', isPositive: true, borderColor: '#f39c12', textColor: 'text-warning' },
    { titre: 'Oppositions / Fraudes', valeur: '12', variation: '-2% (30j)', isPositive: false, borderColor: '#e74c3c', textColor: 'text-danger' }
  ];

  transactionsRecentes = [
    { date: '12/07/2026 14:30', carte: '**** **** **** 4589', marchand: 'Amazon AWS', montant: '- 145.00 USD', statut: 'Approuvé', type: 'En ligne' },
    { date: '12/07/2026 10:15', carte: '**** **** **** 1254', marchand: 'Retrait GAB Plateau', montant: '- 50,000 XOF', statut: 'Approuvé', type: 'Retrait' },
    { date: '11/07/2026 09:45', carte: '**** **** **** 9874', marchand: 'Netflix', montant: '- 15.99 USD', statut: 'Rejeté (Plafond)', type: 'En ligne' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
