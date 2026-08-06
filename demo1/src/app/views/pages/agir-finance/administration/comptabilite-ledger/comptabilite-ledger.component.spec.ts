import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ComptabiliteLedgerComponent } from './comptabilite-ledger.component';

describe('ComptabiliteLedgerComponent', () => {
  let component: ComptabiliteLedgerComponent;
  let fixture: ComponentFixture<ComptabiliteLedgerComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ComptabiliteLedgerComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ComptabiliteLedgerComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
