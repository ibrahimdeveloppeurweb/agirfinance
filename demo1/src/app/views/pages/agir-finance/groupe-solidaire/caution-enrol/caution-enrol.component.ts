import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, Router } from '@angular/router';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-caution-enrol',
  standalone: true,
  imports: [CommonModule, RouterLink, FormsModule],
  templateUrl: './caution-enrol.component.html'
})
export class CautionEnrolComponent {
  newReferentNom = '';
  newReferentCommunaute = '';
  newReferentTelephone = '';
  newReferentEmail = '';
  newReferentFonction = '';
  
  constructor(private router: Router) {}

  submitEnrol() {
    if (this.newReferentNom) {
      // Simulation of save
      this.router.navigate(['/agir-finance/groupe/caution']);
    }
  }
}
