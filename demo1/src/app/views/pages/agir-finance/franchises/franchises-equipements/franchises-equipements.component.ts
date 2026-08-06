import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-equipements',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-equipements.component.html',
  styleUrls: ['./franchises-equipements.component.scss']
})
export class FranchisesEquipementsComponent implements OnInit {

  equipements = [
    { id: 'TPE-84920', type: 'Terminal Biométrique mPOS', agent: 'Boutique Kassoum (Mali)', date: '12/03/2026', statut: 'En service', batterie: '85%' },
    { id: 'TPE-84921', type: 'Terminal Biométrique mPOS', agent: 'Pharmacie Santé (CI)', date: '15/04/2026', statut: 'En réparation', batterie: '0%' },
    { id: 'KIT-102', type: 'Kit Branding (Enseigne + Gilets)', agent: 'Distributeur Sanogo', date: '01/05/2026', statut: 'Livré', batterie: 'N/A' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
