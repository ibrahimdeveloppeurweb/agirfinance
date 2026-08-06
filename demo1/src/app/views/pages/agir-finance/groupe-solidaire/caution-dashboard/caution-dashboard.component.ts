import { Component, OnInit, TemplateRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { NgbModal } from '@ng-bootstrap/ng-bootstrap';

@Component({
  selector: 'app-caution-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './caution-dashboard.component.html'
})
export class CautionDashboardComponent implements OnInit {
  referentId: string | null = null;

  referent = {
    nom: 'Kouassi Jean',
    communaute: 'Coop. Agricole Bouaké',
    statut: 'Vérifié',
    telephone: '+225 07 55 44 33 22',
    dateEnrolement: '12/01/2025',
    reputationScore: 98 // out of 100
  };

  clients = [
    { nom: 'Koffi Marc', montant: '500 000 FCFA', statut: 'En cours', retards: 0 },
    { nom: 'Yao Sylvain', montant: '200 000 FCFA', statut: 'Soldé', retards: 0 },
    { nom: 'Konan Béatrice', montant: '300 000 FCFA', statut: 'En cours', retards: 1 } // 1 minor delay
  ];

  constructor(private route: ActivatedRoute, private modalService: NgbModal) { }

  ngOnInit(): void {
    const id = this.route.snapshot.paramMap.get('id');
    this.referentId = id;
    
    if (id && id !== 'REF-001') {
      this.referent = {
        nom: 'Utilisateur Test',
        communaute: 'Association Générique',
        statut: 'En attente',
        telephone: '+225 00 00 00 00 00',
        dateEnrolement: '24/07/2025',
        reputationScore: 50
      };
    }
  }

  openAddClientModal(content: TemplateRef<any>) {
    this.modalService.open(content, { centered: true }).result.then((result) => {
      console.log('Client associé');
    }).catch((res) => {});
  }
}
