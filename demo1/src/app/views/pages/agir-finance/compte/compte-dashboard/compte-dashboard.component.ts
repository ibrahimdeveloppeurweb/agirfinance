import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NgApexchartsModule, ApexOptions } from 'ng-apexcharts';
import { RouterLink } from '@angular/router';
import { ThemeCssVariableService } from '../../../../../core/services/theme-css-variable.service';

@Component({
  selector: 'app-compte-dashboard',
  standalone: true,
  imports: [CommonModule, NgApexchartsModule, RouterLink],
  templateUrl: './compte-dashboard.component.html'
})
export class CompteDashboardComponent implements OnInit {
  themeCssVariables = inject(ThemeCssVariableService).getThemeCssVariables();

  // KPIs
  stats = {
    totalLiquidite: '142 500 000 FCFA',
    totalComptes: 1254,
    nouveauxComptes: 45,
    volumeJour: '3 200 000 FCFA'
  };

  recentTransactions = [
    { ref: 'TRX-9901', compte: '001-C-0102', type: 'Dépôt', montant: '+50 000 FCFA', date: 'Aujourd\'hui 10:30', statut: 'Succès' },
    { ref: 'TRX-9902', compte: '002-E-1540', type: 'Retrait', montant: '-25 000 FCFA', date: 'Aujourd\'hui 09:15', statut: 'Succès' },
    { ref: 'TRX-9903', compte: '001-C-0888', type: 'Virement', montant: '-10 000 FCFA', date: 'Hier', statut: 'En attente' },
  ];

  public accountTypesChartOptions: ApexOptions | any;
  public cashflowChartOptions: ApexOptions | any;

  ngOnInit(): void {
    this.accountTypesChartOptions = this.buildAccountTypesChart();
    this.cashflowChartOptions = this.buildCashflowChart();
  }

  buildAccountTypesChart() {
    return {
      series: [850, 300, 104],
      chart: { type: 'donut', height: 270 },
      labels: ['Comptes Courants', 'Comptes Épargne', 'Comptes Tontine'],
      colors: ['#00d2d3', '#341f97', '#ff9f43'],
      stroke: { colors: ['#fff'] },
      legend: { show: true, position: 'bottom', fontFamily: this.themeCssVariables.fontFamily },
      dataLabels: { enabled: false },
      plotOptions: {
        pie: {
          donut: {
            size: '70%',
            labels: {
              show: true,
              name: { show: true, fontSize: '13px', color: this.themeCssVariables.secondary },
              value: { show: true, fontSize: '20px', fontWeight: 'bold' },
              total: {
                show: true, showAlways: true,
                label: 'Total Comptes',
                color: this.themeCssVariables.secondary,
                fontSize: '14px'
              }
            }
          }
        }
      }
    };
  }

  buildCashflowChart() {
    return {
      series: [
        { name: 'Dépôts', data: [120, 150, 180, 130, 210, 250] },
        { name: 'Retraits', data: [80, 100, 140, 90, 160, 200] }
      ],
      chart: { type: 'bar', height: 270, toolbar: { show: false } },
      colors: ['#2ecc71', '#e74c3c'],
      plotOptions: { bar: { columnWidth: '60%', borderRadius: 3 } },
      dataLabels: { enabled: false },
      stroke: { show: true, width: 2, colors: ['transparent'] },
      xaxis: { categories: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam'] },
      yaxis: { title: { text: 'Volume (Millions FCFA)', style: { fontFamily: this.themeCssVariables.fontFamily } } },
      fill: { opacity: 1 },
      legend: { position: 'top', fontFamily: this.themeCssVariables.fontFamily }
    };
  }
}
