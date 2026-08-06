import { ComponentFixture, TestBed } from '@angular/core/testing';

import { OperationsHistoriqueComponent } from './operations-historique.component';

describe('OperationsHistoriqueComponent', () => {
  let component: OperationsHistoriqueComponent;
  let fixture: ComponentFixture<OperationsHistoriqueComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [OperationsHistoriqueComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(OperationsHistoriqueComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
