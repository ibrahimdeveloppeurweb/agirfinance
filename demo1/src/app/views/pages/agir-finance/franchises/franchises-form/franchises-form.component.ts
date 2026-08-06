import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-form',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-form.component.html',
  styleUrls: ['./franchises-form.component.scss']
})
export class FranchisesFormComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }

}
