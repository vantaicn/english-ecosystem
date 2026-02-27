package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.USER_NOT_FOUND;

import com.us.aivstep.configs.CustomUserDetails;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.EStatus;
import com.us.aivstep.repository.UserRepository;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {
    private final UserRepository userRepo;

    public UserDetailsServiceImpl(UserRepository userRepo) {
        this.userRepo = userRepo;
    }

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        User user = userRepo.findByEmail(email)
            .orElseThrow(() -> new UsernameNotFoundException(USER_NOT_FOUND));

        return new CustomUserDetails(
            user.getId(),
            user.getEmail(),
            user.getPassword(),
            user.getRole().toString(),
            !EStatus.DEACTIVE.equals(user.getStatus())
        );
    }
}
