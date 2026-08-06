package com.agirfinance.compte_service.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.UUID;

@Data
@AllArgsConstructor
public class JwtResponseDTO {
    private String token;
    private UUID id;
    private String telephone;
}
