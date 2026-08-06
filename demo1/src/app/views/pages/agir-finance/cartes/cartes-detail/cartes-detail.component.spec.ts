import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesDetailComponent } from './cartes-detail.component';

describe('CartesDetailComponent', () => {
  let component: CartesDetailComponent;
  let fixture: ComponentFixture<CartesDetailComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesDetailComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesDetailComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
