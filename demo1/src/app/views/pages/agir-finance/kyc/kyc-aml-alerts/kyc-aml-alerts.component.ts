import { Component, OnInit, ViewChild } from '@angular/core';
import { RouterLink } from '@angular/router';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-kyc-aml-alerts',
  standalone: true,
  imports: [RouterLink, NgxDatatableModule],
  templateUrl: './kyc-aml-alerts.component.html'
})
export class KycAmlAlertsComponent implements OnInit {
  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  @ViewChild('table') table!: DatatableComponent;

  constructor() { }

  ngOnInit(): void {
    this.temp = [
      { id: 'AML-001', client: 'Bin Laden, Osama', typeId: 'Particulier', matchList: 'ONU / OFAC', similarity: '99%', risk: 'Critique', date: '2026-07-20' },
      { id: 'AML-002', client: 'Bamba K.', typeId: 'Particulier', matchList: 'PEP (Politique)', similarity: '85%', risk: 'Élevé', date: '2026-07-21' },
      { id: 'AML-003', client: 'General Trading LLC', typeId: 'Entreprise', matchList: 'Sanctions UE', similarity: '90%', risk: 'Critique', date: '2026-07-19' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
  }

  updateFilter(event: any) {
    const val = event.target.value.toLocaleLowerCase();
    this.rows = this.temp.filter((d: any) => {
      return d.client.toLocaleLowerCase().indexOf(val) !== -1 || d.matchList.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }
}
