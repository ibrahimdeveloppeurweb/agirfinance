import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-audit-trail',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './audit-trail.component.html',
  styleUrls: ['./audit-trail.component.scss']
})
export class AuditTrailComponent implements OnInit {

  audits = [
    { date: '23/07/2026 09:14', user: 'a.koffi', module: 'KYC', action: 'Validation Client', cible: 'KYC-8891', detail: 'Approbation Tier 2', ip: '192.168.1.45', level: 'info' },
    { date: '23/07/2026 08:30', user: 'system', module: 'Ledger', action: 'Rapprochement', cible: 'BCEAO', detail: 'Réconciliation nocturne réussie', ip: '127.0.0.1', level: 'success' },
    { date: '22/07/2026 17:45', user: 'f.sylla', module: 'Paramètres', action: 'Modification Taux', cible: 'Taux Épargne', detail: 'Passage de 3.0% à 3.5%', ip: '10.0.0.8', level: 'warning' },
    { date: '22/07/2026 15:20', user: 'm.bamba', module: 'Crédit', action: 'Rejet Demande', cible: 'PRT-1029', detail: 'Score insuffisant (NPL > 90j)', ip: '192.168.1.12', level: 'danger' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

}
