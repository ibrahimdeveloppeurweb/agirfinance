import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NgApexchartsModule, ApexOptions } from 'ng-apexcharts';
import { RouterLink } from '@angular/router';
import { ThemeCssVariableService } from '../../../../../core/services/theme-css-variable.service';

@Component({
  selector: 'app-kyc-dashboard',
  standalone: true,
  imports: [CommonModule, NgApexchartsModule, RouterLink],
  templateUrl: './kyc-dashboard.component.html'
})
export class KycDashboardComponent implements OnInit {
  themeCssVariables = inject(ThemeCssVariableService).getThemeCssVariables();

  // KPIs
  stats = {
    totalClients: 156,
    validated: 120,
    pending: 25,
    rejected: 11,
    newThisWeek: 18
  };

  recentRegistrations = [
    { id: 'KYC-1140', name: 'Kouakou Marc', phone: '0102030405', status: 'En attente', date: 'Aujourd\'hui' },
    { id: 'KYC-1139', name: 'Traoré Bintou', phone: '0506070809', status: 'Validé', date: 'Hier' },
    { id: 'KYC-1138', name: 'N\'Guessan Paul', phone: '0708091011', status: 'Rejeté', date: 'Hier' },
  ];

  public statusChartOptions: ApexOptions | any;
  public growthChartOptions: ApexOptions | any;

  ngOnInit(): void {
    this.statusChartOptions = this.buildStatusChart();
    this.growthChartOptions = this.buildGrowthChart();
  }

  buildStatusChart() {
    return {
      series: [this.stats.validated, this.stats.pending, this.stats.rejected],
      chart: { type: 'donut', height: 270 },
      labels: ['Validés', 'En Attente', 'Rejetés'],
      colors: ['#2ecc71', '#f39c12', '#e74c3c'],
      stroke: { colors: ['#fff'] },
      legend: { show: true, position: 'bottom', fontFamily: this.themeCssVariables.fontFamily },
      dataLabels: { enabled: false },
      plotOptions: {
        pie: {
          donut: {
            size: '65%',
            labels: {
              show: true,
              total: {
                show: true, showAlways: true,
                label: 'Total',
                color: this.themeCssVariables.secondary,
                fontSize: '12px'
              }
            }
          }
        }
      }
    };
  }

  buildGrowthChart() {
    return {
      series: [{ name: 'Nouveaux Enrôlements', data: [15, 20, 18, 30, 25, 35] }],
      chart: { type: 'bar', height: 270, toolbar: { show: false } },
      colors: ['#3498db'],
      plotOptions: { bar: { columnWidth: '50%', borderRadius: 3 } },
      xaxis: { categories: ['Juil', 'Août', 'Sept', 'Oct', 'Nov', 'Déc'] },
      legend: { show: true, position: 'top', fontFamily: this.themeCssVariables.fontFamily },
      dataLabels: { enabled: false }
    };
  }
}
