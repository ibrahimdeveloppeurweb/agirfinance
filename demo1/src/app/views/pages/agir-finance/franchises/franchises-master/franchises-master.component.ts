import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-master',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-master.component.html',
  styleUrls: ['./franchises-master.component.scss']
})
export class FranchisesMasterComponent implements OnInit {

  showAdvancedFilters = false;

  masterAgents = [
    { id: '1', nom: 'Groupe Kassoum & Frères', pays: 'Mali', region: 'Bamako', sousAgents: 145, volumeMensuel: '450M CFA', statut: 'Actif' },
    { id: '2', nom: 'Distribution Sanogo', pays: 'Côte d\'Ivoire', region: 'Nord (Korhogo)', sousAgents: 82, volumeMensuel: '210M CFA', statut: 'Actif' },
    { id: '3', nom: 'Sarl Tiemoko', pays: 'Burkina Faso', region: 'Bobo-Dioulasso', sousAgents: 34, volumeMensuel: '95M CFA', statut: 'En évaluation' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

}
