import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import Swal from 'sweetalert2';

@Component({
  selector: 'app-notifications-logs',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './notifications-logs.component.html',
  styleUrl: './notifications-logs.component.scss'
})
export class NotificationsLogsComponent {
  showFilters: boolean = false;
  searchTerm: string = '';
  canalFiltre: string = 'Tous';
  statutFiltre: string = 'Tous';

  toggleFilters() {
    this.showFilters = !this.showFilters;
  }

  resetFilters() {
    this.searchTerm = '';
    this.canalFiltre = 'Tous';
    this.statutFiltre = 'Tous';
  }

  // Optional: keeping filtrerLogs if they still want a SweetAlert popup somewhere, or removing it if the inline filter replaces it.
  // Actually, inline filters usually don't need a Swal popup for filtering. I will keep it just in case, but it's probably not needed anymore.
}
