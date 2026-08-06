import { Component, OnInit, ViewChild } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-credit-demandes',
  standalone: true,
  imports: [CommonModule, RouterLink, NgxDatatableModule, FormsModule],
  templateUrl: './credit-demandes.component.html'
})
export class CreditDemandesComponent implements OnInit {
  
  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;
  showAdvancedFilters = false;

  // Filter models
  filterType = '';
  filterScore = '';
  filterRecommandation = '';

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    this.temp = [
      { id: 'REQ-1001', client: 'Ouattara Seydou', type: 'Micro-crédit', montant: '100 000 FCFA', duree: '3 mois', score: 'B', aiDecision: 'Approbation Auto', status: 'En attente' },
      { id: 'REQ-1002', client: 'Coop. Femmes Unies', type: 'Crédit Groupe', montant: '2 500 000 FCFA', duree: '12 mois', score: 'A', aiDecision: 'Approbation Auto', status: 'Approuvé' },
      { id: 'REQ-1003', client: 'Koffi Marc', type: 'Agricole', montant: '500 000 FCFA', duree: '6 mois', score: 'D', aiDecision: 'Risque Élevé', status: 'Rejeté' },
      { id: 'REQ-1004', client: 'Touré Fanta', type: 'Micro-crédit', montant: '50 000 FCFA', duree: '1 mois', score: 'C', aiDecision: 'Revue Manuelle', status: 'En attente' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

  applyFilters() {
    this.rows = this.temp.filter(d => {
      const matchType = this.filterType ? d.type === this.filterType : true;
      const matchScore = this.filterScore ? d.score === this.filterScore : true;
      const matchRec = this.filterRecommandation ? d.aiDecision === this.filterRecommandation : true;
      return matchType && matchScore && matchRec;
    });
    this.table.offset = 0;
  }

  resetFilters() {
    this.filterType = '';
    this.filterScore = '';
    this.filterRecommandation = '';
    this.rows = [...this.temp];
    this.table.offset = 0;
  }

  updateFilter(event: any) {
    const val = event.target.value.toLocaleLowerCase();
    this.rows = this.temp.filter((d: any) => {
      return d.client.toLocaleLowerCase().indexOf(val) !== -1 || d.id.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }

  filterByStatus(status: string) {
    if (!status) {
      this.rows = [...this.temp];
    } else {
      this.rows = this.temp.filter(d => d.status === status);
    }
    this.table.offset = 0;
  }
}
