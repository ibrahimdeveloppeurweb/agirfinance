import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-mobile-money-operations',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './mobile-money-operations.component.html',
  styleUrls: ['./mobile-money-operations.component.scss']
})
export class MobileMoneyOperationsComponent implements OnInit {
  
  activeTab = 'depot'; // depot, retrait
  operateur = 'orange'; // orange, mtn, moov
  
  montant: number | null = null;
  telephone = '';
  frais = 0;
  total = 0;

  constructor() { }

  ngOnInit(): void {
  }

  setTab(tab: string) {
    this.activeTab = tab;
    this.calculerFrais();
  }

  setOperateur(op: string) {
    this.operateur = op;
  }

  calculerFrais() {
    if (!this.montant) {
      this.frais = 0;
      this.total = 0;
      return;
    }
    
    // Zéro Frais Caché policy : 0% on deposit, 1% on withdrawal (standardized)
    if (this.activeTab === 'depot') {
      this.frais = 0;
      this.total = this.montant;
    } else {
      this.frais = this.montant * 0.01; // 1% frais
      this.total = this.montant + this.frais;
    }
  }
}
