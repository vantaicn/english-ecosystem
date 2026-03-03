package com.us.aivstep.configs;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import org.springframework.web.filter.CorsFilter;

@Configuration
public class CorsConfig {

    @Bean
    public CorsFilter corsFilter() {
        final UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        CorsConfiguration config = new CorsConfiguration();
        
        config.setAllowCredentials(true);
        
        config.addAllowedOriginPattern("http://localhost:3000");
        config.addAllowedOriginPattern("http://194.233.77.39:3000");
        config.addAllowedOriginPattern("https://vantai.id.vn");
        config.addAllowedOriginPattern("https://aivstep.llms.vn");
        
        config.addAllowedHeader("*");
        
        config.addAllowedMethod("*");
        
        config.addExposedHeader("Authorization");
        
        source.registerCorsConfiguration("/**", config);
        return new CorsFilter(source);
    }
}
