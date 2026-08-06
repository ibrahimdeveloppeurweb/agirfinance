import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NgApexchartsModule, ApexOptions } from 'ng-apexcharts';
import { RouterLink } from '@angular/router';
import { ThemeCssVariableService } from '../../../../../core/services/theme-css-variable.service';

@Component({
  selector: 'app-credit-dashboard',
  standalone: true,
  imports: [CommonModule, NgApexchartsModule, RouterLink],
  templateUrl: './credit-dashboard.component.html'
})
export class CreditDashboardComponent implements OnInit {
  themeCssVariables = inject(ThemeCssVariableService).getThemeCssVariables();

  // KPIs
  stats = {
    encoursTotal: '850 000 000 FCFA',
    decaisseMois: '125 500 000 FCFA',
    tauxNPL: '4.2%', // Non-Performing Loans
    tauxRecouvrement: '95.8%'
  };

  recentApprovals = [
    { ref: 'CRD-2026-901', client: 'Coopérative Agricole "Agnéby"', montant: '5 000 000 FCFA', taux: '8%', duree: '12 mois', score: 'A+', date: 'Aujourd\'hui' },
    { ref: 'CRD-2026-902', client: 'Bamba Ali (Commerçant)', montant: '500 000 FCFA', taux: '12%', duree: '6 mois', score: 'B', date: 'Hier' },
    { ref: 'CRD-2026-903', client: 'Diallo Aminata', montant: '150 000 FCFA', taux: '15%', duree: '3 mois', score: 'C', date: 'Hier' }
  ];

  public portfolioChartOptions: ApexOptions | any;
  public nplTrendChartOptions: ApexOptions | any;

  ngOnInit(): void {
    this.portfolioChartOptions = this.buildPortfolioChart();
    this.nplTrendChartOptions = this.buildNplTrendChart();
  }

  buildPortfolioChart() {
    return {
      series: [45, 25, 20, 10],
      chart: { type: 'donut', height: 270 },
      labels: ['Commerce', 'Agriculture', 'Transport', 'Consommation (Particuliers)'],
      colors: ['#00d2d3', '#2ecc71', '#f39c12', '#9b59b6'],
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
                label: 'Portefeuille',
                color: this.themeCssVariables.secondary,
                fontSize: '14px'
              }
            }
          }
        }
      }
    };
  }

  buildNplTrendChart() {
    return {
      series: [
        { name: 'Taux NPL (%)', data: [5.1, 4.8, 4.5, 4.6, 4.3, 4.2] }
      ],
      chart: { type: 'area', height: 270, toolbar: { show: false } },
      colors: ['#e74c3c'],
      fill: {
        type: 'gradient',
        gradient: { shadeIntensity: 1, opacityFrom: 0.7, opacityTo: 0.1, stops: [0, 90, 100] }
      },
      dataLabels: { enabled: false },
      stroke: { curve: 'smooth', width: 2 },
      xaxis: { categories: ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'] },
      yaxis: { min: 0, max: 10, title: { text: 'Taux de Défaut (%)' } }
    };
  }
}
