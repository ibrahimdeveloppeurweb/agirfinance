import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-passerelle-ussd',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './passerelle-ussd.component.html',
  styleUrls: ['./passerelle-ussd.component.scss']
})
export class PasserelleUssdComponent implements OnInit {

  statutServeur = 'Actif';
  tempsReponse = '1.2s';
  sessionsActives = 45;
  
  logs = [
    { heure: '12:05:32', tel: '+225 07 45 88 12 90', session: 'USSD-4590', requete: '*144*1# (Solde)', reponse: 'Votre solde est 15000 FCFA', statut: '200 OK' },
    { heure: '12:04:10', tel: '+225 05 55 10 99 21', session: 'USSD-4589', requete: '*144*2# (Mini-relevé)', reponse: 'Dernières tx: -500, +2000', statut: '200 OK' },
    { heure: '12:01:45', tel: '+225 01 02 03 04 05', session: 'USSD-4588', requete: '*144*3# (Virement)', reponse: 'Timeout Opérateur', statut: '504 Timeout' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  restartGateway() {
    this.statutServeur = 'Redémarrage...';
    setTimeout(() => {
      this.statutServeur = 'Actif';
    }, 2000);
  }

}
