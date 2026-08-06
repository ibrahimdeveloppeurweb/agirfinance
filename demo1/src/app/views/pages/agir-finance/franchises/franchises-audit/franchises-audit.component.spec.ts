import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesAuditComponent } from './franchises-audit.component';

describe('FranchisesAuditComponent', () => {
  let component: FranchisesAuditComponent;
  let fixture: ComponentFixture<FranchisesAuditComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesAuditComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesAuditComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
