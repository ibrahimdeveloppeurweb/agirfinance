import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TransparenceTarifsComponent } from './transparence-tarifs.component';

describe('TransparenceTarifsComponent', () => {
  let component: TransparenceTarifsComponent;
  let fixture: ComponentFixture<TransparenceTarifsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [TransparenceTarifsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TransparenceTarifsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
