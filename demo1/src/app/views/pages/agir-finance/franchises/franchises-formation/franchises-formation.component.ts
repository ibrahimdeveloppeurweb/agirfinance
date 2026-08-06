import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-formation',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-formation.component.html',
  styleUrls: ['./franchises-formation.component.scss']
})
export class FranchisesFormationComponent implements OnInit {

  formations = [
    { module: 'Lutte contre le Blanchiment', progression: 100, statut: 'Certifié' },
    { module: 'Service Client & Ethique', progression: 85, statut: 'En cours' },
    { module: 'Évaluation des Risques de Crédit', progression: 0, statut: 'À faire' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
