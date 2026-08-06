import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesForexComponent } from './franchises-forex.component';

describe('FranchisesForexComponent', () => {
  let component: FranchisesForexComponent;
  let fixture: ComponentFixture<FranchisesForexComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesForexComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesForexComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
