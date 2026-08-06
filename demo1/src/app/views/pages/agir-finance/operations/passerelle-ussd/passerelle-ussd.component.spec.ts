import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PasserelleUssdComponent } from './passerelle-ussd.component';

describe('PasserelleUssdComponent', () => {
  let component: PasserelleUssdComponent;
  let fixture: ComponentFixture<PasserelleUssdComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [PasserelleUssdComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(PasserelleUssdComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
