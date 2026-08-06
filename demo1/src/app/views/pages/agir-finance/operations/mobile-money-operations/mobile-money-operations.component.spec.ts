import { ComponentFixture, TestBed } from '@angular/core/testing';

import { MobileMoneyOperationsComponent } from './mobile-money-operations.component';

describe('MobileMoneyOperationsComponent', () => {
  let component: MobileMoneyOperationsComponent;
  let fixture: ComponentFixture<MobileMoneyOperationsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [MobileMoneyOperationsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(MobileMoneyOperationsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
