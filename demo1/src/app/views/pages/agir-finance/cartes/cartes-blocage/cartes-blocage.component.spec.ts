import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesBlocageComponent } from './cartes-blocage.component';

describe('CartesBlocageComponent', () => {
  let component: CartesBlocageComponent;
  let fixture: ComponentFixture<CartesBlocageComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesBlocageComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesBlocageComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
