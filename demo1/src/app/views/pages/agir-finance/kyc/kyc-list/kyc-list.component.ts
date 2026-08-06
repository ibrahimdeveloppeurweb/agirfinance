import { Component, OnInit, ViewChild } from '@angular/core';
// Force recompilation
import { RouterLink } from '@angular/router';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-kyc-list',
  standalone: true,
  imports: [
    RouterLink,
    NgxDatatableModule
  ],
  templateUrl: './kyc-list.component.html'
})
export class KycListComponent implements OnInit {
  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;
  
  showAdvancedFilters = false;
  
  // KPIs
  totalCount = 0;
  validatedCount = 0;
  pendingCount = 0;
  rejectedCount = 0;

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    // Mock data for KYC clients until backend integration
    this.temp = [
      { id: 'KYC-1001', nom: 'Kouassi', prenom: 'Jean', telephone: '+225 0102030405', statut: 'Validé', date: '2026-07-20' },
      { id: 'KYC-1002', nom: 'Diallo', prenom: 'Aminata', telephone: '+225 0506070809', statut: 'En attente', date: '2026-07-21' },
      { id: 'KYC-1003', nom: 'Bamba', prenom: 'Lamine', telephone: '+225 0708091011', statut: 'Rejeté', date: '2026-07-19' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
    this.calculateKPIs();
  }
  
  calculateKPIs() {
    this.totalCount = this.temp.length;
    this.validatedCount = this.temp.filter(c => c.statut === 'Validé').length;
    this.pendingCount = this.temp.filter(c => c.statut === 'En attente').length;
    this.rejectedCount = this.temp.filter(c => c.statut === 'Rejeté').length;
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
      return d.nom.toLocaleLowerCase().indexOf(val) !== -1 || d.prenom.toLocaleLowerCase().indexOf(val) !== -1 || d.telephone.indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }
  
  filterByStatus(event: any) {
    const val = event.target.value;
    if (!val) {
      this.rows = [...this.temp];
    } else {
      this.rows = this.temp.filter(d => d.statut === val);
    }
    this.table.offset = 0;
  }
}
