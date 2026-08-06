import { Component, OnInit } from '@angular/core';
import { RouterLink } from '@angular/router';
import { NgbNavModule } from '@ng-bootstrap/ng-bootstrap';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-kyc-detail',
  standalone: true,
  imports: [RouterLink, NgbNavModule, CommonModule],
  templateUrl: './kyc-detail.component.html'
})
export class KycDetailComponent implements OnInit {
  activeTab = 1;
  
  // Mock Data
  client = {
    id: 'KYC-1001',
    nom: 'Kouassi',
    prenom: 'Jean',
    telephone: '+225 0102030405',
    email: 'jean.kouassi@email.com',
    dateNaissance: '1985-04-12',
    profession: 'Commerçant',
    statut: 'En attente',
    tier: 'Tier 2 (Standard)',
    riskScore: 'Moyen'
  };

  auditLogs = [
    { date: '2026-07-21 10:30', user: 'Système', action: 'Création du dossier' },
    { date: '2026-07-21 10:32', user: 'Système', action: 'Scan CNI terminé (Match: 95%)' },
    { date: '2026-07-21 10:35', user: 'API Sanctions', action: 'Vérification OFAC/ONU: Aucun résultat (Clear)' }
  ];

  constructor() { }

  ngOnInit(): void {
  }

  approveKYC() {
    this.client.statut = 'Validé';
    this.auditLogs.unshift({ date: new Date().toLocaleString(), user: 'Agent Actuel', action: 'Dossier approuvé manuellement' });
  }

  rejectKYC() {
    this.client.statut = 'Rejeté';
    this.auditLogs.unshift({ date: new Date().toLocaleString(), user: 'Agent Actuel', action: 'Dossier rejeté manuellement' });
  }
}
