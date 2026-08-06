import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesMasterFloatComponent } from './franchises-master-float.component';

describe('FranchisesMasterFloatComponent', () => {
  let component: FranchisesMasterFloatComponent;
  let fixture: ComponentFixture<FranchisesMasterFloatComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesMasterFloatComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesMasterFloatComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
