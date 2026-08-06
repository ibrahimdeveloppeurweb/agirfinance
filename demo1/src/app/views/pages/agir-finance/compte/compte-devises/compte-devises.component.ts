import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-compte-devises',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './compte-devises.component.html'
})
export class CompteDevisesComponent implements OnInit {
  rates = [
    { currency: 'USD', code: 'US Dollar', buy: 605.50, sell: 615.20, trend: 'up' },
    { currency: 'EUR', code: 'Euro', buy: 655.95, sell: 655.95, trend: 'stable' }, // Pegged
    { currency: 'GBP', code: 'British Pound', buy: 770.10, sell: 785.40, trend: 'down' },
    { currency: 'CNY', code: 'Chinese Yuan', buy: 85.30, sell: 88.10, trend: 'up' },
    { currency: 'NGN', code: 'Nigerian Naira', buy: 0.40, sell: 0.45, trend: 'down' }
  ];

  exchangeLogs = [
    { id: 'FX-001', client: 'Agri Export SA', from: 'FCFA', to: 'EUR', amount: '10 000 000', rate: 655.95, date: 'Aujourd\'hui 11:30', status: 'Exécuté' },
    { id: 'FX-002', client: 'Tech Solutions', from: 'USD', to: 'FCFA', amount: '5 000', rate: 605.50, date: 'Aujourd\'hui 09:15', status: 'Exécuté' },
    { id: 'FX-003', client: 'Kouassi Jean', from: 'FCFA', to: 'USD', amount: '500 000', rate: 615.20, date: 'Hier', status: 'En attente' }
  ];

  // Calculator state
  calcFrom = 'FCFA';
  calcTo = 'USD';
  calcAmount = 0;
  calcResult = 0;

  constructor() { }

  ngOnInit(): void {
  }

  calculateExchange() {
    if (this.calcFrom === 'FCFA' && this.calcTo === 'USD') {
      this.calcResult = this.calcAmount / 615.20;
    } else if (this.calcFrom === 'USD' && this.calcTo === 'FCFA') {
      this.calcResult = this.calcAmount * 605.50;
    } else if (this.calcFrom === 'FCFA' && this.calcTo === 'EUR') {
      this.calcResult = this.calcAmount / 655.95;
    } else if (this.calcFrom === 'EUR' && this.calcTo === 'FCFA') {
      this.calcResult = this.calcAmount * 655.95;
    } else {
      this.calcResult = 0;
    }
  }
}
