import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import Swal from 'sweetalert2';

@Component({
  selector: 'app-contrats-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './contrats-dashboard.component.html',
  styleUrl: './contrats-dashboard.component.scss'
})
export class ContratsDashboardComponent {

  relancer(ref: string) {
    Swal.fire({
      title: `Relancer le contrat ${ref}?`,
      text: "Un email et un SMS de rappel seront envoyés au client.",
      icon: 'question',
      showCancelButton: true,
      confirmButtonColor: '#6571ff',
      cancelButtonColor: '#ff3366',
      confirmButtonText: 'Oui, envoyer!',
      cancelButtonText: 'Annuler'
    }).then((result) => {
      if (result.isConfirmed) {
        Swal.fire('Relance envoyée!', 'Le client a été notifié avec succès.', 'success');
      }
    });
  }

  voirPDF(ref: string) {
    Swal.fire({
      title: `Aperçu du contrat ${ref}`,
      text: "Ouverture du document PDF sécurisé...",
      icon: 'info',
      confirmButtonText: 'Fermer',
      confirmButtonColor: '#6571ff'
    });
  }

  annulerContrat(ref: string) {
    Swal.fire({
      title: 'Êtes-vous sûr?',
      text: `Vous êtes sur le point d'annuler le contrat ${ref}. Cette action est irréversible!`,
      icon: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#ff3366',
      cancelButtonColor: '#6c757d',
      confirmButtonText: 'Oui, annuler!',
      cancelButtonText: 'Retour'
    }).then((result) => {
      if (result.isConfirmed) {
        Swal.fire('Annulé!', 'Le contrat a été annulé.', 'success');
      }
    });
  }
}
