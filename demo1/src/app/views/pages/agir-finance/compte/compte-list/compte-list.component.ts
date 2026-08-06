import { Component, OnInit, ViewChild } from '@angular/core';
import { RouterLink } from '@angular/router';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-compte-list',
  standalone: true,
  imports: [RouterLink, NgxDatatableModule],
  templateUrl: './compte-list.component.html'
})
export class CompteListComponent implements OnInit {
  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  showAdvancedFilters = false;

  // KPIs
  totalCount = 0;
  courantCount = 0;
  epargneCount = 0;
  bloqueCount = 0;

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    this.temp = [
      { id: '001-C-0102', client: 'Kouassi Jean', type: 'Courant', solde: '150 000 FCFA', tier: 'Tier 2', statut: 'Actif' },
      { id: '002-E-1540', client: 'Diallo Aminata', type: 'Épargne', solde: '5 000 000 FCFA', tier: 'Tier 3', statut: 'Actif' },
      { id: '001-C-0888', client: 'Transports Ivoire', type: 'Pro / Business', solde: '12 500 000 FCFA', tier: 'Tier 3', statut: 'Actif' },
      { id: '003-T-0012', client: 'Groupe Solidaire "Espoir"', type: 'Tontine', solde: '200 000 FCFA', tier: 'Tier 1', statut: 'Bloqué' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
    this.calculateKPIs();
  }

  calculateKPIs() {
    this.totalCount = this.temp.length;
    this.courantCount = this.temp.filter(c => c.type === 'Courant' || c.type === 'Pro / Business').length;
    this.epargneCount = this.temp.filter(c => c.type === 'Épargne').length;
    this.bloqueCount = this.temp.filter(c => c.statut === 'Bloqué').length;
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

  resetFilters() {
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

  filterByType(event: any) {
    const val = event.target.value;
    if (!val) {
      this.rows = [...this.temp];
    } else {
      this.rows = this.temp.filter(d => d.type === val);
    }
    this.table.offset = 0;
  }
}
