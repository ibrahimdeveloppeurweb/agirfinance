import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesFormationComponent } from './franchises-formation.component';

describe('FranchisesFormationComponent', () => {
  let component: FranchisesFormationComponent;
  let fixture: ComponentFixture<FranchisesFormationComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesFormationComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesFormationComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
