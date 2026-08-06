package com.agirfinance.mobilemoney_service.repository;

import com.agirfinance.mobilemoney_service.domain.TransactionMobileMoney;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface MobileMoneyRepository extends JpaRepository<TransactionMobileMoney, UUID> {
    List<TransactionMobileMoney> findByClientIdOrderByCreatedAtDesc(UUID clientId);
}
