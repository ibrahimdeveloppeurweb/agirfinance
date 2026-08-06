import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ContratsDashboardComponent } from './contrats-dashboard.component';

describe('ContratsDashboardComponent', () => {
  let component: ContratsDashboardComponent;
  let fixture: ComponentFixture<ContratsDashboardComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ContratsDashboardComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ContratsDashboardComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
