import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-cartes-plafonds',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './cartes-plafonds.component.html',
  styleUrls: ['./cartes-plafonds.component.scss']
})
export class CartesPlafondsComponent implements OnInit {

  plafondPaiement = 150000;
  plafondRetrait = 50000;
  
  paiementEnLigne = true;
  paiementSansContact = false;
  paiementEtranger = true;

  // Options Internationales
  conversionDevise = true;
  geoAfrique = true;
  geoEurope = false;
  geoAmeriques = false;
  geoAsie = false;

  constructor() { }

  ngOnInit(): void {
  }

  savePlafonds() {
    alert("Les nouveaux plafonds et paramètres de sécurité (incluant les règles géographiques) ont été mis à jour avec succès sur le réseau.");
  }

}
