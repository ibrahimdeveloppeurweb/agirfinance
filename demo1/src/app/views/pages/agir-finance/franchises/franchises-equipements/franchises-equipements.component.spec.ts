import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesEquipementsComponent } from './franchises-equipements.component';

describe('FranchisesEquipementsComponent', () => {
  let component: FranchisesEquipementsComponent;
  let fixture: ComponentFixture<FranchisesEquipementsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesEquipementsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesEquipementsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
