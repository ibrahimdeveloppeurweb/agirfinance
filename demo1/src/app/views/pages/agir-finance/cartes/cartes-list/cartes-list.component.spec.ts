import { ComponentFixture, TestBed } from '@angular/core/testing';

import { CartesListComponent } from './cartes-list.component';

describe('CartesListComponent', () => {
  let component: CartesListComponent;
  let fixture: ComponentFixture<CartesListComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [CartesListComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(CartesListComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
