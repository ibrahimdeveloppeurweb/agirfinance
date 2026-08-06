import { ComponentFixture, TestBed } from '@angular/core/testing';

import { FranchisesMapComponent } from './franchises-map.component';

describe('FranchisesMapComponent', () => {
  let component: FranchisesMapComponent;
  let fixture: ComponentFixture<FranchisesMapComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [FranchisesMapComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(FranchisesMapComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
