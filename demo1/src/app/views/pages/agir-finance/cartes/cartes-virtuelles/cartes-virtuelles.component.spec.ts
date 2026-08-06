import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesVirtuellesComponent } from './cartes-virtuelles.component';

describe('CartesVirtuellesComponent', () => {
  let component: CartesVirtuellesComponent;
  let fixture: ComponentFixture<CartesVirtuellesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesVirtuellesComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesVirtuellesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
