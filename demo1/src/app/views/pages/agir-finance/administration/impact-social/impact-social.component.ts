import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-impact-social',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './impact-social.component.html',
  styleUrls: ['./impact-social.component.scss']
})
export class ImpactSocialComponent implements OnInit {

  kpis = [
    { titre: 'Femmes Financées', valeur: '64%', description: 'Taux de pénétration féminine' },
    { titre: 'Crédits Sans Garantie', valeur: '1.2M USD', description: 'Accordés via Caution Morale' },
    { titre: 'Zones Rurales', valeur: '48%', description: 'Clients hors centres urbains' },
    { titre: 'Groupes Solidaires', valeur: '3,450', description: 'Tontines digitales actives' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
