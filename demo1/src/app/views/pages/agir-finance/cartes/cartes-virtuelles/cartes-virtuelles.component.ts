import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-cartes-virtuelles',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './cartes-virtuelles.component.html',
  styleUrls: ['./cartes-virtuelles.component.scss']
})
export class CartesVirtuellesComponent implements OnInit {

  typeCarte = 'unique'; // 'unique' ou 'multiple'
  montantPlafond = 50000;
  
  constructor() { }

  ngOnInit(): void {
  }

}
