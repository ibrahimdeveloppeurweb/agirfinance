import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesDashboardComponent } from './cartes-dashboard.component';

describe('CartesDashboardComponent', () => {
  let component: CartesDashboardComponent;
  let fixture: ComponentFixture<CartesDashboardComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesDashboardComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesDashboardComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
