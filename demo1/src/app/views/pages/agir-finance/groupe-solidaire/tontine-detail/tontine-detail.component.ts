import { Component, OnInit, TemplateRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-tontine-detail',
  standalone: true,
  imports: [CommonModule, RouterLink, NgbModule, FormsModule],
  templateUrl: './tontine-detail.component.html'
})
export class TontineDetailComponent implements OnInit {

  groupeId = 'GRP-2026-01';

  groupe = {
    nom: 'Femmes Dynamiques d\'Abobo',
    dateCreation: '15/02/2026',
    referentInterne: 'Bamba Affoué',
    tauxRemboursementGlobal: 100, // %
    fondsSolidarite: '50 000 FCFA'
  };

  membres = [
    { nom: 'Bamba Affoué', role: 'Présidente', statutMembre: 'Validé', pret: '500 000 FCFA', resteAPayer: '300 000 FCFA', statutPret: 'À jour' },
    { nom: 'Koné Fatou', role: 'Membre', statutMembre: 'Validé', pret: '500 000 FCFA', resteAPayer: '300 000 FCFA', statutPret: 'À jour' },
    { nom: 'Cissé Aminata', role: 'Membre', statutMembre: 'Validé', pret: '500 000 FCFA', resteAPayer: '350 000 FCFA', statutPret: 'À jour' },
    { nom: 'Yao N\'Goran', role: 'Membre', statutMembre: 'Validé', pret: '500 000 FCFA', resteAPayer: '0 FCFA', statutPret: 'Soldé' },
    { nom: 'Touré Mariam', role: 'Nouveau', statutMembre: 'En attente de validation', pret: 'N/A', resteAPayer: 'N/A', statutPret: 'Non applicable' }
  ];

  newMembreNom = '';

  constructor(private route: ActivatedRoute, private modalService: NgbModal) { }

  ngOnInit(): void {
    const id = this.route.snapshot.paramMap.get('id');
    if (id) {
      this.groupeId = id;
    }
  }

  openInviteModal(content: TemplateRef<any>) {
    this.modalService.open(content, { centered: true }).result.then((result) => {
      if (result === 'Inviter' && this.newMembreNom.trim() !== '') {
        this.membres.push({
          nom: this.newMembreNom,
          role: 'Nouveau',
          statutMembre: 'En attente de validation',
          pret: 'N/A',
          resteAPayer: 'N/A',
          statutPret: 'Non applicable'
        });
        this.newMembreNom = '';
      }
    }, (reason) => {
      this.newMembreNom = '';
    });
  }

}
