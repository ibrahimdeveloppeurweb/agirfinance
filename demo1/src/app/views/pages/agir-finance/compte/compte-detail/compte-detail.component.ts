import { Component, OnInit } from '@angular/core';
import { RouterLink } from '@angular/router';
import { NgbNavModule } from '@ng-bootstrap/ng-bootstrap';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-compte-detail',
  standalone: true,
  imports: [RouterLink, NgbNavModule, CommonModule],
  templateUrl: './compte-detail.component.html'
})
export class CompteDetailComponent implements OnInit {
  activeTab = 1;

  compte = {
    id: '001-C-0102',
    client: 'Kouassi Jean',
    type: 'Compte Courant',
    solde: '150 000 FCFA',
    tierKYC: 'Tier 2 (Standard)',
    statut: 'Actif',
    dateOuverture: '2026-01-15'
  };

  transactions = [
    { ref: 'TRX-101', date: '2026-07-21 10:30', libelle: 'Dépôt Agent', montant: '+50 000 FCFA', soldeApres: '150 000 FCFA' },
    { ref: 'TRX-100', date: '2026-07-20 14:15', libelle: 'Achat Marchand', montant: '-15 000 FCFA', soldeApres: '100 000 FCFA' },
    { ref: 'TRX-099', date: '2026-07-18 09:00', libelle: 'Réception Virement', montant: '+115 000 FCFA', soldeApres: '115 000 FCFA' },
  ];

  releves = [
    { mois: 'Juin 2026', dateGen: '2026-07-01', format: 'PDF' },
    { mois: 'Mai 2026', dateGen: '2026-06-01', format: 'PDF' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
