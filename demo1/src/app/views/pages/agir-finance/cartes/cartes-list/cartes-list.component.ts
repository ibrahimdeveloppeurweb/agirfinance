import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-cartes-list',
  standalone: true,
  imports: [CommonModule, RouterLink, FormsModule],
  templateUrl: './cartes-list.component.html',
  styleUrls: ['./cartes-list.component.scss']
})
export class CartesListComponent implements OnInit {

  searchTerm = '';
  activeFilter = 'Toutes';
  statutFiltre = 'Tous';
  reseauFiltre = 'Tous';
  showFilters = true;

  cartes = [
    { id: 'C-8930', titulaire: 'KOFFI Amadou', type: 'Physique', reseau: 'VISA', statut: 'Active', solde: '45,000 XOF', expiration: '12/28', numeros: '**** 4589' },
    { id: 'C-8931', titulaire: 'SANOGO Awa', type: 'Virtuelle', reseau: 'Mastercard', statut: 'Active', solde: '150,000 XOF', expiration: '06/27', numeros: '**** 1254' },
    { id: 'C-8932', titulaire: 'SYLLA Oumar', type: 'Physique', reseau: 'VISA', statut: 'Bloquée', solde: '0 XOF', expiration: '11/29', numeros: '**** 9874' },
    { id: 'C-8933', titulaire: 'DIALLO Binta', type: 'Virtuelle', reseau: 'VISA', statut: 'Expirée', solde: '2,500 XOF', expiration: '05/26', numeros: '**** 3321' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  get cartesFiltrees() {
    return this.cartes.filter(c => {
      // Filtre par type (boutons)
      if (this.activeFilter !== 'Toutes' && c.type !== this.activeFilter) {
        return false;
      }
      
      // Filtre par statut
      if (this.statutFiltre !== 'Tous' && c.statut !== this.statutFiltre) {
        return false;
      }

      // Filtre par réseau
      if (this.reseauFiltre !== 'Tous' && c.reseau !== this.reseauFiltre) {
        return false;
      }
      
      // Filtre par recherche (titulaire ou 4 chiffres)
      if (this.searchTerm.trim() !== '') {
        const term = this.searchTerm.toLowerCase();
        if (!c.titulaire.toLowerCase().includes(term) && !c.numeros.includes(term)) {
          return false;
        }
      }
      
      return true;
    });
  }

  setFilter(filter: string) {
    this.activeFilter = filter;
  }

  resetFilters() {
    this.searchTerm = '';
    this.statutFiltre = 'Tous';
    this.reseauFiltre = 'Tous';
    this.activeFilter = 'Toutes';
  }

  toggleFilters() {
    this.showFilters = !this.showFilters;
  }

}
