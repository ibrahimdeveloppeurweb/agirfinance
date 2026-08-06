import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-audit',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-audit.component.html',
  styleUrls: ['./franchises-audit.component.scss']
})
export class FranchisesAuditComponent implements OnInit {

  anomalies = [
    { date: '10/05/2026', agent: 'Alimentation Générale (Yamoussoukro)', type: 'Dépôts fragmentés (Smurfing)', gravite: 'Haute', statut: 'En cours d\'investigation' },
    { date: '09/05/2026', agent: 'Boutique Koffi (San Pedro)', type: 'Activité hors horaires', gravite: 'Moyenne', statut: 'Avertissement envoyé' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
