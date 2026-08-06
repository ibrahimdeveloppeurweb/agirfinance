import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import Swal from 'sweetalert2';

@Component({
  selector: 'app-notifications-templates',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './notifications-templates.component.html',
  styleUrl: './notifications-templates.component.scss'
})
export class NotificationsTemplatesComponent {

  editTemplate(name: string) {
    Swal.fire({
      title: `Édition: ${name}`,
      html: `
        <div class="mb-3 text-start">
          <label class="form-label">Nom du modèle</label>
          <input type="text" class="form-control" value="${name}">
        </div>
        <div class="mb-3 text-start">
          <label class="form-label">Contenu du message</label>
          <textarea class="form-control" rows="4">Texte de ${name} ici...</textarea>
        </div>
      `,
      showCancelButton: true,
      confirmButtonText: 'Sauvegarder',
      cancelButtonText: 'Annuler',
      confirmButtonColor: '#6571ff',
      cancelButtonColor: '#ff3366'
    }).then((result) => {
      if (result.isConfirmed) {
        Swal.fire('Sauvegardé!', 'Le modèle a été mis à jour.', 'success');
      }
    });
  }

  createTemplate() {
    Swal.fire({
      title: 'Nouveau Modèle',
      html: `
        <input type="text" id="swal-input1" class="form-control mb-3" placeholder="Titre du modèle">
        <textarea id="swal-input2" class="form-control" placeholder="Contenu du message (ex: Bonjour [nom]...)" rows="3"></textarea>
      `,
      showCancelButton: true,
      confirmButtonText: 'Créer',
      cancelButtonText: 'Annuler',
      confirmButtonColor: '#6571ff'
    }).then((result) => {
      if (result.isConfirmed) {
        Swal.fire('Créé!', 'Le nouveau modèle a été ajouté.', 'success');
      }
    });
  }
}
