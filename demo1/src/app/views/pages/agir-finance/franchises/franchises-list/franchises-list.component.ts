import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-list',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-list.component.html',
  styleUrls: ['./franchises-list.component.scss']
})
export class FranchisesListComponent implements OnInit {

  showAdvancedFilters = false;

  agents = [
    { id: 'AGT-0012', nom: 'Boutique Diallo', responsable: 'Amadou Diallo', ville: 'Abidjan', quartier: 'Abobo', solde: 250000, statut: 'Actif' },
    { id: 'AGT-0013', nom: 'Pharmacie Santé', responsable: 'Dr. Konan', ville: 'Bouaké', quartier: 'Commerce', solde: 1500000, statut: 'Actif' },
    { id: 'AGT-0014', nom: 'Coopérative CAK', responsable: 'Soro N.', ville: 'Korhogo', quartier: 'Centre', solde: 500000, statut: 'Actif' },
    { id: 'AGT-0015', nom: 'Alimentation Générale', responsable: 'Kouassi B.', ville: 'Yamoussoukro', quartier: 'Habitat', solde: 15000, statut: 'Suspendu' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

}
