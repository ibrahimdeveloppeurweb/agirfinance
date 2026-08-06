import { Component, OnInit, ViewChild, TemplateRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-caution-annuaire',
  standalone: true,
  imports: [CommonModule, RouterLink, NgxDatatableModule, FormsModule, NgbModule],
  templateUrl: './caution-annuaire.component.html'
})
export class CautionAnnuaireComponent implements OnInit {

  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  showAdvancedFilters = false;
  filterStatut = '';
  filterRisque = '';

  newReferentNom = '';
  newReferentCommunaute = '';

  selectedReferent: any = null;
  clients: any[] = [];

  @ViewChild('table') table!: DatatableComponent;

  constructor(private modalService: NgbModal) { }

  ngOnInit(): void {
    this.temp = [
      { id: 'REF-001', nom: 'Kouassi Jean', communaute: 'Coop. Agricole Bouaké', statut: 'Vérifié', recommandes: 12, performance: '98%', risque: 'Faible', telephone: '+225 07 55 44 33 22', dateEnrolement: '12/01/2025', reputationScore: 98 },
      { id: 'REF-002', nom: 'Touré Mariam', communaute: 'Assoc. Femmes Abobo', statut: 'Vérifié', recommandes: 45, performance: '92%', risque: 'Faible', telephone: '+225 05 11 22 33 44', dateEnrolement: '05/03/2025', reputationScore: 92 },
      { id: 'REF-003', nom: 'Diarrassouba Ali', communaute: 'Syndicat Transporteurs', statut: 'En attente', recommandes: 0, performance: 'N/A', risque: 'Inconnu', telephone: '+225 01 99 88 77 66', dateEnrolement: '10/06/2025', reputationScore: 0 },
      { id: 'REF-004', nom: 'Bamba Souleymane', communaute: 'Marché Adjamé', statut: 'Suspendu', recommandes: 8, performance: '65%', risque: 'Critique', telephone: '+225 07 22 33 44 55', dateEnrolement: '22/11/2024', reputationScore: 65 }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

  updateFilter(event: any) {
    const val = event.target.value.toLocaleLowerCase();
    this.rows = this.temp.filter((d: any) => {
      return d.nom.toLocaleLowerCase().indexOf(val) !== -1 || d.communaute.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }

  openEnrollModal(content: TemplateRef<any>) {
    this.modalService.open(content, { centered: true }).result.then((result) => {
      if (result === 'Enroler' && this.newReferentNom.trim() !== '') {
        const newReferent = {
          id: 'REF-00' + (this.temp.length + 1),
          nom: this.newReferentNom,
          communaute: this.newReferentCommunaute || 'Non assigné',
          statut: 'En attente',
          recommandes: 0,
          performance: 'N/A',
          risque: 'Inconnu',
          telephone: '+225 00 00 00 00 00',
          dateEnrolement: new Date().toLocaleDateString('fr-FR'),
          reputationScore: 0
        };
        this.temp.unshift(newReferent);
        this.rows = [...this.temp];
        this.newReferentNom = '';
        this.newReferentCommunaute = '';
      }
    }, (reason) => {
      this.newReferentNom = '';
      this.newReferentCommunaute = '';
    });
  }

  viewReferent(row: any) {
    this.selectedReferent = row;
    this.clients = [
      { nom: 'Koffi Marc', montant: '500 000 FCFA', statut: 'En cours', retards: 0 },
      { nom: 'Yao Sylvain', montant: '200 000 FCFA', statut: 'Soldé', retards: 0 },
      { nom: 'Konan Béatrice', montant: '300 000 FCFA', statut: 'En cours', retards: 1 }
    ];
  }

  closeReferent() {
    this.selectedReferent = null;
  }

}
