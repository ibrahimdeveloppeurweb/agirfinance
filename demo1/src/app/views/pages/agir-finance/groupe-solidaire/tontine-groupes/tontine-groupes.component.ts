import { Component, OnInit, ViewChild, TemplateRef } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { FormsModule } from '@angular/forms';
import { NgbModal, NgbModule } from '@ng-bootstrap/ng-bootstrap';
import { ColumnMode, DatatableComponent, NgxDatatableModule } from '@siemens/ngx-datatable';

@Component({
  selector: 'app-tontine-groupes',
  standalone: true,
  imports: [CommonModule, RouterLink, NgxDatatableModule, FormsModule, NgbModule],
  templateUrl: './tontine-groupes.component.html'
})
export class TontineGroupesComponent implements OnInit {

  rows: any[] = [];
  temp: any[] = [];
  loadingIndicator = true;
  ColumnMode = ColumnMode;

  newGroupName = '';
  showAdvancedFilters = false;
  filterStatut = '';
  filterTaux = '';

  @ViewChild('table') table!: DatatableComponent;

  constructor(private modalService: NgbModal) { }

  ngOnInit(): void {
    this.temp = [
      { id: 'GRP-2026-01', nom: 'Femmes Dynamiques d\'Abobo', membres: 5, encours: '2 500 000 FCFA', tauxRemb: '100%', statut: 'Actif' },
      { id: 'GRP-2026-02', nom: 'Coopérative Riziculteurs', membres: 8, encours: '8 000 000 FCFA', tauxRemb: '95%', statut: 'Actif' },
      { id: 'GRP-2026-03', nom: 'Commerçants Adjamé Centre', membres: 4, encours: '0 FCFA', tauxRemb: 'N/A', statut: 'En création' },
      { id: 'GRP-2026-04', nom: 'Association Jeunesse Treichville', membres: 6, encours: '1 200 000 FCFA', tauxRemb: '65%', statut: 'En difficulté' }
    ];
    this.rows = [...this.temp];
    this.loadingIndicator = false;
  }

  toggleAdvancedFilters() {
    this.showAdvancedFilters = !this.showAdvancedFilters;
  }

  updateFilter(event: any) {
    const val = event.target.value.toLocaleLowerCase();
    this.rows = this.temp.filter((d: any) => {
      return d.nom.toLocaleLowerCase().indexOf(val) !== -1 || d.id.toLocaleLowerCase().indexOf(val) !== -1 || !val;
    });
    this.table.offset = 0;
  }

  openCreateModal(content: TemplateRef<any>) {
    this.modalService.open(content, { centered: true }).result.then((result) => {
      if (result === 'Creer' && this.newGroupName.trim() !== '') {
        const newGroup = {
          id: 'GRP-2026-0' + (this.temp.length + 1),
          nom: this.newGroupName,
          membres: 1, // Le créateur
          encours: '0 FCFA',
          tauxRemb: 'N/A',
          statut: 'En création'
        };
        this.temp.unshift(newGroup);
        this.rows = [...this.temp];
        this.newGroupName = '';
      }
    }, (reason) => {
      this.newGroupName = '';
    });
  }

}
