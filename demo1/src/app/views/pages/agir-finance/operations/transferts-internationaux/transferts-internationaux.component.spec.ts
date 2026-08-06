import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TransfertsInternationauxComponent } from './transferts-internationaux.component';

describe('TransfertsInternationauxComponent', () => {
  let component: TransfertsInternationauxComponent;
  let fixture: ComponentFixture<TransfertsInternationauxComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [TransfertsInternationauxComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TransfertsInternationauxComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
