import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-comptabilite-ledger',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './comptabilite-ledger.component.html',
  styleUrls: ['./comptabilite-ledger.component.scss']
})
export class ComptabiliteLedgerComponent implements OnInit {

  showAdvancedFilters = false;

  ledgerEntries = [
    { date: '23/07/2026', ref: 'TRX-98210', compteDebit: 'C-CLIENT-001', compteCredit: 'C-COM-AGENT', montant: 1500, libelle: 'Commission Retrait Agent', statut: 'Validé' },
    { date: '23/07/2026', ref: 'TRX-98211', compteDebit: 'C-DEPOT-BCEAO', compteCredit: 'C-FLOAT-MASTER', montant: 25000000, libelle: 'Approv. Float Master Agent', statut: 'Validé' },
    { date: '22/07/2026', ref: 'TRX-98205', compteDebit: 'C-PRET-CLIENT', compteCredit: 'C-CLIENT-002', montant: 500000, libelle: 'Déblocage Prêt Solidaire', statut: 'Validé' },
    { date: '22/07/2026', ref: 'TRX-98204', compteDebit: 'C-CLIENT-005', compteCredit: 'C-FEE-AGIR', montant: 200, libelle: 'Frais SMS / USSD', statut: 'Validé' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

}
