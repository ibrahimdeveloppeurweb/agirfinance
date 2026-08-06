package com.agirfinance.compte_service.service;

import com.agirfinance.compte_service.domain.Client;
import com.agirfinance.compte_service.dto.JwtResponseDTO;
import com.agirfinance.compte_service.dto.LoginRequestDTO;
import com.agirfinance.compte_service.dto.RegisterRequestDTO;
import com.agirfinance.compte_service.repository.ClientRepository;
import com.agirfinance.compte_service.security.JwtUtils;
import com.agirfinance.compte_service.security.UserDetailsImpl;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class AuthService {

    private final AuthenticationManager authenticationManager;
    private final ClientRepository clientRepository;
    private final PasswordEncoder encoder;
    private final JwtUtils jwtUtils;
    private final CompteService compteService;

    @Transactional
    public Client registerUser(RegisterRequestDTO signUpRequest) {
        if (clientRepository.findByTelephone(signUpRequest.getTelephone()).isPresent()) {
            throw new RuntimeException("Erreur : Ce numéro de téléphone est déjà utilisé !");
        }

        Client client = Client.builder()
                .nom(signUpRequest.getNom())
                .prenom(signUpRequest.getPrenom())
                .telephone(signUpRequest.getTelephone())
                .codePin(encoder.encode(signUpRequest.getCodePin()))
                .niveauKyc(signUpRequest.getNiveauKyc())
                .build();

        client = clientRepository.save(client);
        
        // Créer un compte bancaire par défaut lors de l'inscription
        compteService.creerCompte(client.getId());

        return client;
    }

    public JwtResponseDTO authenticateUser(LoginRequestDTO loginRequest) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(loginRequest.getTelephone(), loginRequest.getCodePin()));

        SecurityContextHolder.getContext().setAuthentication(authentication);
        String jwt = jwtUtils.generateJwtToken(authentication);
        
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();

        return new JwtResponseDTO(jwt, userDetails.getId(), userDetails.getUsername());
    }
}
