import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import Swal from 'sweetalert2';

@Component({
  selector: 'app-notifications-dashboard',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './notifications-dashboard.component.html',
  styleUrl: './notifications-dashboard.component.scss'
})
export class NotificationsDashboardComponent {

  nouvelleCampagne() {
    Swal.fire({
      title: 'Nouvelle Campagne SMS',
      html: `
        <div class="mb-3 text-start">
          <label class="form-label">Liste de diffusion</label>
          <select class="form-select">
            <option>Tous les clients actifs</option>
            <option>Clients en retard de paiement</option>
            <option>Membres Tontine</option>
          </select>
        </div>
        <div class="mb-3 text-start">
          <label class="form-label">Modèle à utiliser</label>
          <select class="form-select">
            <option>Alerte Échéance Crédit</option>
            <option>Promo Fin d'Année</option>
            <option>Message personnalisé...</option>
          </select>
        </div>
      `,
      showCancelButton: true,
      confirmButtonText: 'Lancer l\'envoi',
      cancelButtonText: 'Annuler',
      confirmButtonColor: '#6571ff',
      cancelButtonColor: '#ff3366'
    }).then((result) => {
      if (result.isConfirmed) {
        Swal.fire('En cours d\'envoi', 'La campagne SMS a été démarrée.', 'success');
      }
    });
  }
}
