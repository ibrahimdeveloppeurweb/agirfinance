import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-rapprochement',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './rapprochement.component.html',
  styleUrls: ['./rapprochement.component.scss']
})
export class RapprochementComponent implements OnInit {

  dateFilter = '22/07/2026';
  statutGlobal = 'En cours'; // En cours, Terminé
  
  // Différences
  ecarts = [
    { id: 'REC-001', date: '22/07/2026', source: 'Orange Money', tx_interne: 'TX-9021', montant_interne: 15000, montant_partenaire: 0, statut: 'Non trouvé chez Partenaire' },
    { id: 'REC-002', date: '22/07/2026', source: 'MTN MoMo', tx_interne: 'TX-9045', montant_interne: 10000, montant_partenaire: 10500, statut: 'Différence de montant' },
    { id: 'REC-003', date: '21/07/2026', source: 'BCEAO', tx_interne: 'Non trouvé', montant_interne: 0, montant_partenaire: 500000, statut: 'Reçu non crédité' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  lancerRapprochement() {
    this.statutGlobal = 'Terminé';
  }

}
