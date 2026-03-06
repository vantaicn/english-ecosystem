package com.us.aivstep.configs;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Configuration for serving static resources (files from uploads folder).
 */
@Configuration
public class StaticResourceConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Serve files from uploads/audios directory
        registry.addResourceHandler("/uploads/audios/**")
                .addResourceLocations("file:uploads/audios/");
        
        // Serve files from uploads/images directory
        registry.addResourceHandler("/uploads/images/**")
                .addResourceLocations("file:uploads/images/");
        
        // Serve files from uploads/videos directory
        registry.addResourceHandler("/uploads/videos/**")
                .addResourceLocations("file:uploads/videos/");
                
        registry.addResourceHandler("/uploads/chat/**")
                .addResourceLocations("file:uploads/chat/");
        
        // Serve files from uploads/private directory (speaking audio)
        // TODO: For now, only open the private folder for quick access; authentication will be handled later.
        registry.addResourceHandler("/uploads/private/**")
                .addResourceLocations("file:uploads/private/");
    }
}
