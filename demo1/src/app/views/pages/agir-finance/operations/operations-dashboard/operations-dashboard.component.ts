import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { NgApexchartsModule } from 'ng-apexcharts';

import {
  ApexAxisChartSeries,
  ApexChart,
  ApexXAxis,
  ApexDataLabels,
  ApexTooltip,
  ApexStroke,
  ApexYAxis,
  ApexTheme,
  ApexLegend,
  ApexGrid,
  ApexFill,
  ApexNonAxisChartSeries,
  ApexPlotOptions
} from "ng-apexcharts";

export type VolumeChartOptions = {
  series: ApexAxisChartSeries;
  chart: ApexChart;
  xaxis: ApexXAxis;
  stroke: ApexStroke;
  dataLabels: ApexDataLabels;
  yaxis: ApexYAxis;
  labels: string[];
  legend: ApexLegend;
  colors: string[];
  grid: ApexGrid;
};

export type CanalChartOptions = {
  series: ApexNonAxisChartSeries;
  chart: ApexChart;
  labels: string[];
  colors: string[];
  legend: ApexLegend;
  dataLabels: ApexDataLabels;
  plotOptions: ApexPlotOptions;
  stroke: ApexStroke;
};

@Component({
  selector: 'app-operations-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink, NgApexchartsModule],
  templateUrl: './operations-dashboard.component.html',
  styleUrls: ['./operations-dashboard.component.scss']
})
export class OperationsDashboardComponent implements OnInit {

  public volumeChartOptions!: Partial<VolumeChartOptions>;
  public canalChartOptions!: Partial<CanalChartOptions>;

  constructor() { }

  ngOnInit(): void {
    this.initVolumeChart();
    this.initCanalChart();
  }

  private initVolumeChart() {
    this.volumeChartOptions = {
      series: [
        {
          name: "Dépôts (Cash-In)",
          data: [45, 52, 38, 24, 33, 26, 21, 20, 6, 8, 15, 10]
        },
        {
          name: "Retraits (Cash-Out)",
          data: [35, 41, 62, 42, 13, 18, 29, 37, 36, 51, 32, 35]
        },
        {
          name: "Virements",
          data: [87, 57, 74, 99, 75, 38, 62, 47, 82, 56, 45, 47]
        }
      ],
      chart: {
        type: 'line',
        height: 300,
        parentHeightOffset: 0,
        foreColor: '#999',
        toolbar: { show: false }
      },
      colors: ['#10b981', '#f59e0b', '#6571ff'],
      grid: {
        borderColor: "rgba(77, 138, 240, .1)",
        padding: { bottom: -4 }
      },
      xaxis: {
        categories: ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin', 'Juil', 'Août', 'Sep', 'Oct', 'Nov', 'Déc'],
        axisBorder: { show: false },
        axisTicks: { show: false },
        tooltip: { enabled: false }
      },
      yaxis: {
        labels: {
          formatter: (value) => { return value + " M"; }
        }
      },
      stroke: { width: 3, curve: 'smooth' },
      dataLabels: { enabled: false },
      legend: { show: true, position: 'top' }
    };
  }

  private initCanalChart() {
    this.canalChartOptions = {
      series: [45, 30, 15, 10],
      chart: {
        height: 300,
        type: "donut",
        foreColor: '#999'
      },
      stroke: { colors: ['rgba(0,0,0,0)'] },
      colors: ["#f5a623", "#ffcc00", "#6571ff", "#10b981"], // Orange, MTN, Virement, Moov
      labels: ["Orange Money", "MTN MoMo", "Virement Bancaire", "Moov Money"],
      legend: { show: true, position: 'bottom' },
      dataLabels: { enabled: false },
      plotOptions: {
        pie: {
          donut: {
            size: '70%',
            labels: {
              show: true,
              name: { show: true, fontSize: '14px' },
              value: { show: true, fontSize: '20px' },
              total: { show: true, showAlways: true, label: 'Total', fontSize: '16px' }
            }
          }
        }
      }
    };
  }
}
