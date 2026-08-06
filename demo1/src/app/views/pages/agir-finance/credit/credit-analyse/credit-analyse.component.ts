import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, RouterLink } from '@angular/router';

@Component({
  selector: 'app-credit-analyse',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './credit-analyse.component.html'
})
export class CreditAnalyseComponent implements OnInit {

  demandeId = 'REQ-1001';

  // Mock data for the specific request
  demande = {
    client: 'Ouattara Seydou',
    kycLevel: 'Tier 2 (Particulier Standard)',
    produit: 'Micro-crédit',
    montant: '100 000 FCFA',
    duree: '3 mois',
    taux: '5%',
    scoreGlobal: 'B',
    decisionIA: 'Approbation Auto',
    statut: 'En attente'
  };

  // 3 pillars scoring analysis
  piliers = {
    flux: { score: 85, poids: '40%', detail: 'Dépôts réguliers (hebdo) sur les 6 derniers mois. Épargne stable.' },
    caution: { score: 70, poids: '35%', detail: 'Membre actif de la Tontine "Solidarité Abobo". 1 retard mineur l\'an dernier.' },
    mobile: { score: 92, poids: '25%', detail: 'Paiements factures SODECI/CIE très ponctuels via Mobile Money.' }
  };

  constructor(private route: ActivatedRoute) { }

  ngOnInit(): void {
    const id = this.route.snapshot.paramMap.get('id');
    if (id) {
      this.demandeId = id;
    }
  }
}
