import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesDashboardComponent } from './franchises-dashboard.component';

describe('FranchisesDashboardComponent', () => {
  let component: FranchisesDashboardComponent;
  let fixture: ComponentFixture<FranchisesDashboardComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesDashboardComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesDashboardComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
