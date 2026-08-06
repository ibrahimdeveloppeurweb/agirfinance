import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesMasterComponent } from './franchises-master.component';

describe('FranchisesMasterComponent', () => {
  let component: FranchisesMasterComponent;
  let fixture: ComponentFixture<FranchisesMasterComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesMasterComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesMasterComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
