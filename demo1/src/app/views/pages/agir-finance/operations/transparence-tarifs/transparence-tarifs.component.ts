import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-transparence-tarifs',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './transparence-tarifs.component.html',
  styleUrls: ['./transparence-tarifs.component.scss']
})
export class TransparenceTarifsComponent implements OnInit {

  fraisDepot = 0; // 0%
  fraisRetrait = 1; // 1%
  fraisVirement = 0; // 0 FCFA

  montantSimul = 50000;
  fraisSimul = 500;

  constructor() { }

  ngOnInit(): void {
  }

  calculerSimulateur() {
    this.fraisSimul = (this.montantSimul * this.fraisRetrait) / 100;
  }

}
