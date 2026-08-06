import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesCommissionsComponent } from './franchises-commissions.component';

describe('FranchisesCommissionsComponent', () => {
  let component: FranchisesCommissionsComponent;
  let fixture: ComponentFixture<FranchisesCommissionsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesCommissionsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesCommissionsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
