import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-map',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-map.component.html',
  styleUrls: ['./franchises-map.component.scss']
})
export class FranchisesMapComponent implements OnInit {

  regions = [
    { nom: 'Abidjan', agents: 450, statut: 'Forte Couverture' },
    { nom: 'Bouaké', agents: 120, statut: 'Couverture Moyenne' },
    { nom: 'Korhogo', agents: 85, statut: 'En croissance' },
    { nom: 'San Pedro', agents: 90, statut: 'Couverture Moyenne' },
    { nom: 'Man', agents: 30, statut: 'Faible (Zone Blanche)' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
