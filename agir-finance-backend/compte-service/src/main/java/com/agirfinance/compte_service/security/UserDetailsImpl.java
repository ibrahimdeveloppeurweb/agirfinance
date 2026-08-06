package com.agirfinance.compte_service.security;

import com.agirfinance.compte_service.domain.Client;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.Collections;
import java.util.UUID;

@AllArgsConstructor
@Getter
public class UserDetailsImpl implements UserDetails {

    private UUID id;
    private String username; // used for telephone
    private String password; // used for codePin
    private Collection<? extends GrantedAuthority> authorities;

    public static UserDetailsImpl build(Client client) {
        return new UserDetailsImpl(
                client.getId(),
                client.getTelephone(),
                client.getCodePin(),
                Collections.emptyList()
        );
    }

    @Override
    public boolean isAccountNonExpired() { return true; }

    @Override
    public boolean isAccountNonLocked() { return true; }

    @Override
    public boolean isCredentialsNonExpired() { return true; }

    @Override
    public boolean isEnabled() { return true; }
}
