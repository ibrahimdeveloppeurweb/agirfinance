import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-transferts-internationaux',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  templateUrl: './transferts-internationaux.component.html',
  styleUrls: ['./transferts-internationaux.component.scss']
})
export class TransfertsInternationauxComponent implements OnInit {

  partenaire = 'ria'; // ria, wu, moneygram, swift
  codeTransfert = '';
  montantDevise: number | null = null;
  devise = 'EUR';
  tauxChange = 655.957;
  montantFCFA: number = 0;
  nomExpediteur = '';
  nomBeneficiaire = '';

  recentTransfers = [
    { id: 'RIA-837492', partenaire: 'Ria', date: '22/07/2026', expediteur: 'Touré K.', devise: '150 EUR', fcfa: '98 393 FCFA', statut: 'Payé' },
    { id: 'WU-992314', partenaire: 'Western Union', date: '21/07/2026', expediteur: 'Bamba S.', devise: '200 USD', fcfa: '121 500 FCFA', statut: 'Payé' },
    { id: 'SWT-00192', partenaire: 'SWIFT', date: '20/07/2026', expediteur: 'Entreprise Paris', devise: '5000 EUR', fcfa: '3 279 785 FCFA', statut: 'En attente' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  setPartenaire(p: string) {
    this.partenaire = p;
  }

  calculerConversion() {
    if (this.montantDevise) {
      if (this.devise === 'EUR') this.tauxChange = 655.957;
      if (this.devise === 'USD') this.tauxChange = 607.50;
      
      this.montantFCFA = Math.round(this.montantDevise * this.tauxChange);
    } else {
      this.montantFCFA = 0;
    }
  }

}
