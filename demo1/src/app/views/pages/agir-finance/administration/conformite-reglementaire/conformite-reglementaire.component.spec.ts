import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ConformiteReglementaireComponent } from './conformite-reglementaire.component';

describe('ConformiteReglementaireComponent', () => {
  let component: ConformiteReglementaireComponent;
  let fixture: ComponentFixture<ConformiteReglementaireComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ConformiteReglementaireComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ConformiteReglementaireComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
