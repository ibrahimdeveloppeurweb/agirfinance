import { ComponentFixture, TestBed } from '@angular/core/testing';

import { NotificationsLogsComponent } from './notifications-logs.component';

describe('NotificationsLogsComponent', () => {
  let component: NotificationsLogsComponent;
  let fixture: ComponentFixture<NotificationsLogsComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [NotificationsLogsComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(NotificationsLogsComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
