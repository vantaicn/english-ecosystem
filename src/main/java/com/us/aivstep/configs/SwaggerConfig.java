package com.us.aivstep.configs;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import io.swagger.v3.oas.models.tags.Tag;
import java.util.List;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SwaggerConfig {

    @Bean
    public OpenAPI customOpenAPI() {
        return new OpenAPI()
            .info(new Info()
                .title("AIVstep API")
                .description("API documentation for AIVstep - English Learning Platform")
                .version("1.0.0")
            )
            .addSecurityItem(new SecurityRequirement().addList("BearerAuth"))
            .components(new Components()
                .addSecuritySchemes("BearerAuth",
                    new SecurityScheme()
                        .name("Authorization")
                        .type(SecurityScheme.Type.HTTP)
                        .scheme("bearer")
                        .bearerFormat("JWT")
                )
            )
            // Define tag order - numbered prefixes ensure proper alphabetical ordering
            .tags(List.of(
                // Authentication & User
                new Tag().name("01. Authentication")
                    .description("APIs for user registration, login and token refresh"),
                new Tag().name("02. User Management")
                    .description("APIs for user profile management"),
                
                // VSTEP Related (grouped together)
                new Tag().name("03. VSTEP Tests")
                    .description("APIs for VSTEP test management"),
                new Tag().name("04. VSTEP Sections")
                    .description("APIs for managing VSTEP sections"),
                new Tag().name("05. VSTEP Section Practice")
                    .description("APIs for practicing individual VSTEP sections"),
                new Tag().name("06. VSTEP Full Test Practice")
                    .description("APIs for full VSTEP test practice"),
                
                // Flyer Related (grouped together)
                new Tag().name("07. Flyer Tests")
                    .description("APIs for Flyer test management"),
                new Tag().name("08. Flyer Sections")
                    .description("APIs for managing Flyer sections"),
                new Tag().name("09. Flyer Section Practice")
                    .description("APIs for Flyer section practice"),
                new Tag().name("10. Flyer Full Test Practice")
                    .description("APIs for full Flyer test practice"),
                
                // Learning Content
                new Tag().name("11. Vocabulary Management")
                    .description("APIs for vocabulary management"),
                new Tag().name("12. Grammar Management")
                    .description("APIs for grammar management"),
                new Tag().name("13. Pronunciation Management")
                    .description("APIs for pronunciation management"),
                
                // Exercises
                new Tag().name("14. Vocabulary Exercise")
                    .description("APIs for vocabulary exercise management"),
                new Tag().name("15. Grammar Exercise")
                    .description("APIs for grammar exercise management"),
                new Tag().name("16. Pronunciation Exercise")
                    .description("APIs for pronunciation exercise management"),
                new Tag().name("17. Listening Exercise")
                    .description("APIs for listening exercise management"),
                
                // Community & System
                new Tag().name("18. Forum")
                    .description("APIs for forum post management"),
                new Tag().name("19. Topic Management")
                    .description("APIs for topic management (Admin only)"),
                new Tag().name("20. Notification")
                    .description("APIs for notification management")
            ));
    }
}
