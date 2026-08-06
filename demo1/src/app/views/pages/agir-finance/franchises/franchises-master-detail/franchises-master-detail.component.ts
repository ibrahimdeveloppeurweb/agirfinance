import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-franchises-master-detail',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './franchises-master-detail.component.html',
  styleUrls: ['./franchises-master-detail.component.scss']
})
export class FranchisesMasterDetailComponent implements OnInit {

  constructor() { }

  ngOnInit(): void {
  }

}
