import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TresorerieAlmComponent } from './tresorerie-alm.component';

describe('TresorerieAlmComponent', () => {
  let component: TresorerieAlmComponent;
  let fixture: ComponentFixture<TresorerieAlmComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [TresorerieAlmComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TresorerieAlmComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
