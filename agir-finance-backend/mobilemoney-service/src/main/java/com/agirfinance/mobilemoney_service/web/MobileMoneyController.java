package com.agirfinance.mobilemoney_service.web;

import com.agirfinance.mobilemoney_service.dto.TransactionRequestDTO;
import com.agirfinance.mobilemoney_service.dto.TransactionResponseDTO;
import com.agirfinance.mobilemoney_service.service.MobileMoneyService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/mobilemoney")
@RequiredArgsConstructor
public class MobileMoneyController {

    private final MobileMoneyService mobileMoneyService;

    @PostMapping("/cash-in")
    public ResponseEntity<TransactionResponseDTO> effectuerCashIn(@Valid @RequestBody TransactionRequestDTO request) {
        return new ResponseEntity<>(mobileMoneyService.effectuerCashIn(request), HttpStatus.CREATED);
    }

    @PostMapping("/cash-out")
    public ResponseEntity<TransactionResponseDTO> effectuerCashOut(@Valid @RequestBody TransactionRequestDTO request) {
        return new ResponseEntity<>(mobileMoneyService.effectuerCashOut(request), HttpStatus.CREATED);
    }

    @GetMapping("/transactions/{clientId}")
    public ResponseEntity<List<TransactionResponseDTO>> getTransactionsClient(@PathVariable UUID clientId) {
        return ResponseEntity.ok(mobileMoneyService.getTransactionsClient(clientId));
    }
}
