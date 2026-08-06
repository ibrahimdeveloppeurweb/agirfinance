import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute } from '@angular/router';
import { NgbNavModule } from '@ng-bootstrap/ng-bootstrap';

@Component({
  selector: 'app-credit-detail',
  standalone: true,
  imports: [CommonModule, NgbNavModule],
  templateUrl: './credit-detail.component.html'
})
export class CreditDetailComponent implements OnInit {
  
  creditId: string = 'CRD-2026-901';
  activeTab = 1;

  schedule = [
    { no: 1, date: '2026-08-01', capital: '416 666', interets: '33 333', total: '450 000', reste: '4 583 334', status: 'En attente' },
    { no: 2, date: '2026-09-01', capital: '416 666', interets: '30 555', total: '447 221', reste: '4 166 668', status: 'En attente' },
    { no: 3, date: '2026-10-01', capital: '416 666', interets: '27 777', total: '444 443', reste: '3 750 002', status: 'En attente' }
  ];

  constructor(private route: ActivatedRoute) { }

  ngOnInit(): void {
    const id = this.route.snapshot.paramMap.get('id');
    if (id) {
      this.creditId = id;
    }
  }
}
