import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-credit-form',
  standalone: true,
  imports: [CommonModule, RouterLink, FormsModule],
  templateUrl: './credit-form.component.html'
})
export class CreditFormComponent implements OnInit {

  // Form Model
  clientKycId = '';
  produit = '';
  montant = 0;
  duree = 0;
  taux = 8.0;

  constructor() { }

  ngOnInit(): void {
  }

}
