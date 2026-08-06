import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-credit-bureau',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './credit-bureau.component.html'
})
export class CreditBureauComponent implements OnInit {

  historiqueDeclarations = [
    { mois: 'Juin 2026', totalDossiers: 1450, totalNPL: 120, statut: 'Transmis avec succès', dateTransmission: '05/07/2026' },
    { mois: 'Mai 2026', totalDossiers: 1380, totalNPL: 115, statut: 'Transmis avec succès', dateTransmission: '04/06/2026' },
    { mois: 'Avril 2026', totalDossiers: 1250, totalNPL: 108, statut: 'Transmis avec succès', dateTransmission: '05/05/2026' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
