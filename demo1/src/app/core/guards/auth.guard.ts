import { inject } from '@angular/core';
import { ActivatedRouteSnapshot, CanActivateFn, Router, RouterStateSnapshot } from '@angular/router';

export const authGuard: CanActivateFn = (route: ActivatedRouteSnapshot, state: RouterStateSnapshot) => {
  const router = inject(Router);

  if (localStorage.getItem('isLoggedin') === 'true' && localStorage.getItem('isVerified') === 'true') {
    // If the user is logged in AND verified, then return true
    return true;
  }

  if (localStorage.getItem('isLoggedin') === 'true') {
    // User is logged in but not verified (e.g. locked screen)
    router.navigate(['/auth/verification']);
    return false;
  }

  // If the user is not logged in at all, redirect to the login page
  router.navigate(['/auth/login'], { queryParams: { returnUrl: state.url.split('?')[0] } });
  
  return false;
  
};
