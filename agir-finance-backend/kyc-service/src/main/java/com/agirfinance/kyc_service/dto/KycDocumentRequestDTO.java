package com.agirfinance.kyc_service.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class KycDocumentRequestDTO {

    @NotBlank(message = "L'URL de la CNI est obligatoire")
    private String urlCni;

    @NotBlank(message = "L'URL du selfie est obligatoire")
    private String urlSelfie;
}
