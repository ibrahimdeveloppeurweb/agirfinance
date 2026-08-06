package com.agirfinance.groupe_service.repository;

import com.agirfinance.groupe_service.domain.GroupeSolidaire;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface GroupeRepository extends JpaRepository<GroupeSolidaire, UUID> {
}
