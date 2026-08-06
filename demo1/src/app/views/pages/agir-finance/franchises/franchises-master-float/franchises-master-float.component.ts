import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-master-float',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-master-float.component.html',
  styleUrls: ['./franchises-master-float.component.scss']
})
export class FranchisesMasterFloatComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }

}
