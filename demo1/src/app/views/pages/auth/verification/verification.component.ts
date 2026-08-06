import { Component, OnInit, ElementRef, ViewChildren, QueryList } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';

@Component({
  selector: 'app-verification',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './verification.component.html',
  styleUrl: './verification.component.scss'
})
export class VerificationComponent implements OnInit {

  @ViewChildren('otpInput') otpInputs!: QueryList<ElementRef>;
  otpCodes: string[] = ['', '', '', ''];
  timeLeft: number = 91; // 1:31
  timerDisplay: string = '1:31';
  timerInterval: any;
  errorMessage: string = '';

  constructor(private router: Router) { }

  ngOnInit(): void {
    if (localStorage.getItem('isLoggedin') !== 'true') {
      this.router.navigate(['/auth/login']);
      return;
    }
    this.startTimer();
  }

  startTimer() {
    this.timerInterval = setInterval(() => {
      if(this.timeLeft > 0) {
        this.timeLeft--;
        const m = Math.floor(this.timeLeft / 60);
        const s = this.timeLeft % 60;
        this.timerDisplay = `${m}:${s < 10 ? '0' : ''}${s}`;
      } else {
        clearInterval(this.timerInterval);
      }
    }, 1000);
  }

  resendCode() {
    this.otpCodes = ['', '', '', ''];
    this.errorMessage = '';
    this.timeLeft = 91;
    this.timerDisplay = '1:31';
    clearInterval(this.timerInterval);
    this.startTimer();
    this.otpInputs.toArray()[0].nativeElement.focus();
  }

  onKeyUp(event: KeyboardEvent, index: number) {
    this.errorMessage = '';
    const input = event.target as HTMLInputElement;
    const value = input.value;

    if (value && index < 3) {
      this.otpInputs.toArray()[index + 1].nativeElement.focus();
    } else if (event.key === 'Backspace' && !value && index > 0) {
      this.otpInputs.toArray()[index - 1].nativeElement.focus();
    }
    
    if (this.otpCodes.join('').length === 4) {
      if (this.otpCodes.join('') === '1111') {
        localStorage.setItem('isVerified', 'true');
        setTimeout(() => {
          this.router.navigate(['/dashboard']);
        }, 500);
      } else {
        this.errorMessage = 'Code incorrect. Veuillez réessayer.';
        this.otpCodes = ['', '', '', ''];
        this.otpInputs.toArray()[0].nativeElement.focus();
      }
    }
  }
}
