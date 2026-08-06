import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesPlafondsComponent } from './cartes-plafonds.component';

describe('CartesPlafondsComponent', () => {
  let component: CartesPlafondsComponent;
  let fixture: ComponentFixture<CartesPlafondsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesPlafondsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesPlafondsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
