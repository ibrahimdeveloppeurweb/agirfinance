import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-credit-restructuration',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './credit-restructuration.component.html'
})
export class CreditRestructurationComponent implements OnInit {

  // Current NPL state
  resteInitial = 1500000;
  mensualiteInitiale = 250000;
  retard = '95 jours';

  // Restructuring input
  newDuree = 12; // months
  newTaux = 10; // penalty rate

  // Result
  newMensualite = 0;

  constructor() { }

  ngOnInit(): void {
    this.calculerNouvelleMensualite();
  }

  calculerNouvelleMensualite() {
    const t = (this.newTaux / 100) / 12; 
    const n = this.newDuree;
    const m = this.resteInitial;

    this.newMensualite = (m * t) / (1 - Math.pow(1 + t, -n));
  }
}
