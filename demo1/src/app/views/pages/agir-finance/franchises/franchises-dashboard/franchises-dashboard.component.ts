import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-dashboard',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-dashboard.component.html',
  styleUrls: ['./franchises-dashboard.component.scss']
})
export class FranchisesDashboardComponent implements OnInit {

  // Metriques
  totalAgents = 1245;
  agentsActifs = 1180;
  volumeMensuel = 450; // en millions FCFA
  tauxCouvertureRurale = 42; // %

  constructor() { }

  ngOnInit(): void {
  }

}
