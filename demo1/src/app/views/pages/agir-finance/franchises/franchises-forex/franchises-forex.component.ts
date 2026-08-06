import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-franchises-forex',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './franchises-forex.component.html',
  styleUrls: ['./franchises-forex.component.scss']
})
export class FranchisesForexComponent implements OnInit {

  devises = [
    { paire: 'XOF / GNF', nom: 'Franc Guinéen', tauxAchat: '14.50', tauxVente: '15.00', statut: 'Actif' },
    { paire: 'XOF / GHS', nom: 'Cedi Ghanéen', tauxAchat: '0.021', tauxVente: '0.023', statut: 'Actif' },
    { paire: 'XOF / LRD', nom: 'Dollar Libérien', tauxAchat: '0.31', tauxVente: '0.34', statut: 'Actif' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
