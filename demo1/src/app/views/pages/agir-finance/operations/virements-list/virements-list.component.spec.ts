import { ComponentFixture, TestBed } from '@angular/core/testing';

import { VirementsListComponent } from './virements-list.component';

describe('VirementsListComponent', () => {
  let component: VirementsListComponent;
  let fixture: ComponentFixture<VirementsListComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [VirementsListComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(VirementsListComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
