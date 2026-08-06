package com.agirfinance.compte_service.controller;

import com.agirfinance.compte_service.domain.Client;
import com.agirfinance.compte_service.dto.JwtResponseDTO;
import com.agirfinance.compte_service.dto.LoginRequestDTO;
import com.agirfinance.compte_service.dto.RegisterRequestDTO;
import com.agirfinance.compte_service.service.AuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @PostMapping("/register")
    public ResponseEntity<Client> registerUser(@Valid @RequestBody RegisterRequestDTO signUpRequest) {
        Client client = authService.registerUser(signUpRequest);
        return new ResponseEntity<>(client, HttpStatus.CREATED);
    }

    @PostMapping("/login")
    public ResponseEntity<JwtResponseDTO> authenticateUser(@Valid @RequestBody LoginRequestDTO loginRequest) {
        JwtResponseDTO jwtResponse = authService.authenticateUser(loginRequest);
        return ResponseEntity.ok(jwtResponse);
    }
}
