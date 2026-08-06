package com.agirfinance.dashboard_service.repository;

import com.agirfinance.dashboard_service.domain.DashboardPreferences;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface DashboardPreferencesRepository extends JpaRepository<DashboardPreferences, UUID> {
    Optional<DashboardPreferences> findByClientId(UUID clientId);
}
