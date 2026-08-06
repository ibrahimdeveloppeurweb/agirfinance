import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-contrats-create',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  templateUrl: './contrats-create.component.html',
  styleUrl: './contrats-create.component.scss'
})
export class ContratsCreateComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }
}
