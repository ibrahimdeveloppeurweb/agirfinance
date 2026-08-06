import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesMasterFormComponent } from './franchises-master-form.component';

describe('FranchisesMasterFormComponent', () => {
  let component: FranchisesMasterFormComponent;
  let fixture: ComponentFixture<FranchisesMasterFormComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesMasterFormComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesMasterFormComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
