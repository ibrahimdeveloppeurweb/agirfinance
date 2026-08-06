import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-compte-dormants',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './compte-dormants.component.html'
})
export class CompteDormantsComponent implements OnInit {

  dormants = [
    { account: '001-C-0542', client: 'Bamba Ali', balance: '25 000 FCFA', lastActive: '2023-01-10', inactivityDays: 1288, status: 'Dormant (> 1 an)' },
    { account: '002-E-1100', client: 'Touré Fanta', balance: '120 000 FCFA', lastActive: '2016-04-05', inactivityDays: 3759, status: 'Déshérence (> 10 ans)' },
    { account: '001-C-0999', client: 'Koné Yaya', balance: '5 000 FCFA', lastActive: '2025-05-12', inactivityDays: 435, status: 'Inactif (> 6 mois)' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
