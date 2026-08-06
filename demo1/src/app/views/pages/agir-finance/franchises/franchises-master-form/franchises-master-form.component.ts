import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-master-form',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-master-form.component.html',
  styleUrls: ['./franchises-master-form.component.scss']
})
export class FranchisesMasterFormComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }

}
