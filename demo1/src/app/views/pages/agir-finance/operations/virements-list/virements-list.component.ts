import { Component, OnInit, ViewChild } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-virements-list',
  standalone: true,
  imports: [CommonModule, RouterLink, NgxDatatableModule, FormsModule],
  templateUrl: './virements-list.component.html',
  styleUrls: ['./virements-list.component.scss']
})
export class VirementsListComponent implements OnInit {

  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  showAdvancedFilters = false;
  filterType = '';
  filterStatus = '';

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    this.temp = [
      { id: 'VIR-1001', date: '22/07/2026', emetteur: 'Kouassi Jean (CPT-001)', beneficiaire: 'Touré Mariam (CPT-089)', type: 'Interne (C2C)', montant: '50 000 FCFA', frais: '0 FCFA', status: 'Exécuté' },
      { id: 'VIR-1002', date: '22/07/2026', emetteur: 'Entreprise ABC (CPT-045)', beneficiaire: 'Fournisseur XYZ', type: 'Externe (BCEAO)', montant: '1 200 000 FCFA', frais: '1 500 FCFA', status: 'En attente' },
      { id: 'VIR-1003', date: '21/07/2026', emetteur: 'Bamba Souleymane', beneficiaire: 'Paiement Salaire', type: 'Lot (B2C)', montant: '450 000 FCFA', frais: '500 FCFA', status: 'Exécuté' },
      { id: 'VIR-1004', date: '20/07/2026', emetteur: 'Assoc. Femmes Abobo', beneficiaire: 'Remboursement Crédit', type: 'Interne', montant: '150 000 FCFA', frais: '0 FCFA', status: 'Échoué' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

  updateFilter(event: any) {
    const val = event.target.value.toLocaleLowerCase();
    this.rows = this.temp.filter((d: any) => {
      return d.emetteur.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }

}
