import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-tresorerie-alm',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './tresorerie-alm.component.html',
  styleUrls: ['./tresorerie-alm.component.scss']
})
export class TresorerieAlmComponent implements OnInit {

  comptesNostro = [
    { banque: 'BCEAO', devise: 'XOF', solde: '850,000,000', statut: 'Actif' },
    { banque: 'CitiBank NY', devise: 'USD', solde: '1,200,000', statut: 'Actif' },
    { banque: 'Société Générale Paris', devise: 'EUR', solde: '850,000', statut: 'Actif' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
