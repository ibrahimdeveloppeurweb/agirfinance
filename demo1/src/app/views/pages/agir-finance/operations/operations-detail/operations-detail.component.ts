import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, RouterLink } from '@angular/router';

@Component({
  selector: 'app-operations-detail',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './operations-detail.component.html',
  styleUrl: './operations-detail.component.scss'
})
export class OperationsDetailComponent implements OnInit {

  transactionId: string = '';

  constructor(private route: ActivatedRoute) {}

  ngOnInit(): void {
    this.route.paramMap.subscribe(params => {
      this.transactionId = params.get('id') || 'TX-9021';
    });
  }

}
