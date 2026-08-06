import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-compte-gel',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './compte-gel.component.html'
})
export class CompteGelComponent implements OnInit {

  activeHolds = [
    { id: 'HLD-901', account: '001-C-0102', client: 'Kouassi Jean', amount: '50 000 FCFA', reason: 'Avis à Tiers Détenteur (Impôts)', dateStart: '2026-06-15', status: 'Actif' },
    { id: 'HLD-902', account: '001-C-0888', client: 'Transports Ivoire', amount: '2 000 000 FCFA', reason: 'Ordonnance Saisie Conservatoire N° 458', dateStart: '2026-07-10', status: 'Actif' },
    { id: 'HLD-899', account: '002-E-1540', client: 'Diallo Aminata', amount: '15 000 FCFA', reason: 'Frais de justice', dateStart: '2026-05-20', status: 'Levé' }
  ];

  constructor() { }

  ngOnInit(): void {
  }
}
