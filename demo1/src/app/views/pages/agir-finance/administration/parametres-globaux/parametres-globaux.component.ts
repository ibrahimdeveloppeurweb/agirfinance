import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-parametres-globaux',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './parametres-globaux.component.html',
  styleUrls: ['./parametres-globaux.component.scss']
})
export class ParametresGlobauxComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }

}
