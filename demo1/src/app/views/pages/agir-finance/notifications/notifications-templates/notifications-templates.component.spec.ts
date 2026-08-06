import { ComponentFixture, TestBed } from '@angular/core/testing';

import { NotificationsTemplatesComponent } from './notifications-templates.component';

describe('NotificationsTemplatesComponent', () => {
  let component: NotificationsTemplatesComponent;
  let fixture: ComponentFixture<NotificationsTemplatesComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [NotificationsTemplatesComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(NotificationsTemplatesComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
