import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesMasterDetailComponent } from './franchises-master-detail.component';

describe('FranchisesMasterDetailComponent', () => {
  let component: FranchisesMasterDetailComponent;
  let fixture: ComponentFixture<FranchisesMasterDetailComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesMasterDetailComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesMasterDetailComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
