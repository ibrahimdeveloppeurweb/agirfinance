import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ParametresGlobauxComponent } from './parametres-globaux.component';

describe('ParametresGlobauxComponent', () => {
  let component: ParametresGlobauxComponent;
  let fixture: ComponentFixture<ParametresGlobauxComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ParametresGlobauxComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ParametresGlobauxComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
