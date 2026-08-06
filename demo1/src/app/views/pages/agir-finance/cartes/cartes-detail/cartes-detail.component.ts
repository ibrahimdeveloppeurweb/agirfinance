import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-cartes-detail',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './cartes-detail.component.html',
  styleUrls: ['./cartes-detail.component.scss']
})
export class CartesDetailComponent implements OnInit {

  showSensitiveData = false;
  showPin = false;

  carte = {
    titulaire: 'KOFFI Amadou',
    panMasque: '**** **** **** 4589',
    panComplet: '4242 4242 4242 4589',
    cvvMasque: '***',
    cvvComplet: '123',
    pinMasque: '****',
    pinComplet: '0000',
    expiration: '12/28',
    statut: 'Active',
    plafondDispo: '45,000',
    plafondMax: '100,000'
  };

  transactions = [
    { marchand: 'Amazon AWS (Irlande)', date: '12 Jui 2026, 14:30', montant: '- 145.00 USD' },
    { marchand: 'Retrait GAB Plateau', date: '10 Jui 2026, 09:15', montant: '- 50,000 XOF' },
    { marchand: 'Netflix', date: '08 Jui 2026, 20:45', montant: '- 15.99 USD' }
  ];

  logs3DS = [
    { id: '3DS-9021', marchand: 'Amazon AWS', date: '12 Jui 2026, 14:29', statut: 'Validé', methode: 'SMS OTP' },
    { id: '3DS-8945', marchand: 'Netflix', date: '08 Jui 2026, 20:44', statut: 'Échoué (Délai)', methode: 'App Push' },
    { id: '3DS-8946', marchand: 'Netflix', date: '08 Jui 2026, 20:45', statut: 'Validé', methode: 'SMS OTP' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  toggleSensitiveData() {
    this.showSensitiveData = !this.showSensitiveData;
  }

  togglePin() {
    this.showPin = !this.showPin;
  }

  declarerPerte() {
    alert("Procédure de remplacement initiée. La carte **** 4589 va être mise en opposition définitive et une VCC de secours sera générée immédiatement.");
  }

  reinitialiserPin() {
    alert("Un nouveau code PIN temporaire a été envoyé par SMS sécurisé au titulaire.");
  }

}
