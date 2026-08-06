import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import Swal from 'sweetalert2';

@Component({
  selector: 'app-contrats-templates',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './contrats-templates.component.html',
  styleUrl: './contrats-templates.component.scss'
})
export class ContratsTemplatesComponent {

  editTemplate(name: string) {
    Swal.fire({
      title: `Édition: ${name}`,
      html: `
        <div class="mb-3 text-start">
          <label class="form-label">Nom du modèle</label>
          <input type="text" class="form-control" value="${name}">
        </div>
        <div class="mb-3 text-start">
          <label class="form-label">Variables Autorisées</label>
          <input type="text" class="form-control" value="{nom_client}, {montant_pret}, {duree}">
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

  importTemplate() {
    Swal.fire({
      title: 'Importer un Modèle',
      text: 'Sélectionnez un fichier Word (.docx) ou PDF pour générer un nouveau modèle.',
      input: 'file',
      showCancelButton: true,
      confirmButtonText: 'Importer',
      cancelButtonText: 'Annuler',
      confirmButtonColor: '#6571ff'
    }).then((result) => {
      if (result.value) {
        Swal.fire('Succès', 'Le fichier a été importé.', 'success');
      }
    });
  }
}
