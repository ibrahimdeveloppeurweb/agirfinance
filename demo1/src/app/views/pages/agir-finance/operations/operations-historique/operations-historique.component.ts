import { Component, OnInit, ViewChild } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-operations-historique',
  standalone: true,
  imports: [CommonModule, RouterLink, NgxDatatableModule, FormsModule],
  templateUrl: './operations-historique.component.html',
  styleUrls: ['./operations-historique.component.scss']
})
export class OperationsHistoriqueComponent implements OnInit {

  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  showAdvancedFilters = false;
  filterCanal = '';
  filterStatus = '';

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    this.temp = [
      { id: 'TX-9021', date: '22/07/2026 11:30', compte: 'CPT-001 (Kouassi Jean)', canal: 'Mobile Money (Dépôt)', operateur: 'Orange', montant: '+ 15 000 FCFA', refExterne: 'OM-45892', status: 'Réussi' },
      { id: 'TX-9022', date: '22/07/2026 10:15', compte: 'CPT-045 (Entreprise ABC)', canal: 'Virement Sortant', operateur: 'BCEAO', montant: '- 1 200 000 FCFA', refExterne: 'VIR-1002', status: 'En attente' },
      { id: 'TX-9023', date: '21/07/2026 16:45', compte: 'CPT-089 (Touré Mariam)', canal: 'Mobile Money (Retrait)', operateur: 'MTN MoMo', montant: '- 5 000 FCFA', refExterne: 'MTN-8933', status: 'Échoué' },
      { id: 'TX-9024', date: '21/07/2026 09:12', compte: 'CPT-001 (Kouassi Jean)', canal: 'Paiement Crédit', operateur: 'Interne', montant: '- 12 500 FCFA', refExterne: 'CRED-502', status: 'Réussi' }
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
      return d.compte.toLocaleLowerCase().indexOf(val) !== -1 || d.id.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }

}
