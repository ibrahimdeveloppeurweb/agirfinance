import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-credit-simulateur',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './credit-simulateur.component.html'
})
export class CreditSimulateurComponent implements OnInit {

  // Form Model
  montant = 1000000;
  taux = 8.5; // Taux annuel
  duree = 12; // En mois

  // Results
  mensualite = 0;
  totalInterets = 0;
  totalPayer = 0;
  echeancier: any[] = [];

  constructor() { }

  ngOnInit(): void {
    this.calculerEcheancier();
  }

  calculerEcheancier() {
    this.echeancier = [];
    const t = (this.taux / 100) / 12; // Taux mensuel
    const n = this.duree;
    const m = this.montant;

    // Formule mensualité constante: M = P * ( J / (1 - (1+J)^-N) )
    this.mensualite = (m * t) / (1 - Math.pow(1 + t, -n));
    this.totalPayer = this.mensualite * n;
    this.totalInterets = this.totalPayer - m;

    let soldeRestant = m;
    let dateCourante = new Date();

    for (let i = 1; i <= n; i++) {
      dateCourante.setMonth(dateCourante.getMonth() + 1);
      const interetMois = soldeRestant * t;
      const capitalAmorti = this.mensualite - interetMois;
      soldeRestant = soldeRestant - capitalAmorti;

      this.echeancier.push({
        numero: i,
        date: dateCourante.toISOString().split('T')[0],
        capital: capitalAmorti,
        interet: interetMois,
        mensualite: this.mensualite,
        solde: Math.abs(soldeRestant) < 1 ? 0 : soldeRestant
      });
    }
  }
}
