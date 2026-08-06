import { Component, OnInit, ViewChild } from '@angular/core';
import { RouterLink } from '@angular/router';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-kyc-business-list',
  standalone: true,
  imports: [RouterLink, NgxDatatableModule],
  templateUrl: './kyc-business-list.component.html'
})
export class KycBusinessListComponent implements OnInit {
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
    this.temp = [
      { id: 'KYB-5001', entreprise: 'Transports Ivoire', rccm: 'CI-ABJ-2020-B-1234', representant: 'Koné Moussa', telephone: '+225 0102030405', statut: 'Validé' },
      { id: 'KYB-5002', entreprise: 'Agri Export SA', rccm: 'CI-SND-2018-B-5678', representant: 'Diallo Fatou', telephone: '+225 0506070809', statut: 'En attente' },
      { id: 'KYB-5003', entreprise: 'Tech Solutions', rccm: 'CI-ABJ-2023-A-9101', representant: 'Bamba Lamine', telephone: '+225 0708091011', statut: 'Rejeté' }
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
      return d.entreprise.toLocaleLowerCase().indexOf(val) !== -1 || d.rccm.toLocaleLowerCase().indexOf(val) !== -1 || !val;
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
