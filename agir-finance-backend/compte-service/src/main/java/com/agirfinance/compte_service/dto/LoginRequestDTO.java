package com.agirfinance.compte_service.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class LoginRequestDTO {
    
    @NotBlank(message = "Le numéro de téléphone est obligatoire")
    private String telephone;
    
    @NotBlank(message = "Le code PIN est obligatoire")
    private String codePin;
}
