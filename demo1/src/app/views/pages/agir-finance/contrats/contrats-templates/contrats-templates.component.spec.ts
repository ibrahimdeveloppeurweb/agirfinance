import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ContratsTemplatesComponent } from './contrats-templates.component';

describe('ContratsTemplatesComponent', () => {
  let component: ContratsTemplatesComponent;
  let fixture: ComponentFixture<ContratsTemplatesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ContratsTemplatesComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ContratsTemplatesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
