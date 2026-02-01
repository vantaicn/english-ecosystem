package com.us.aivstep.client;

import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentRequest;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentResponse;
import com.us.aivstep.dto.ai.SpeakingAssessmentRequest;
import com.us.aivstep.dto.ai.SpeakingAssessmentResponse;
import com.us.aivstep.dto.ai.WritingAssessmentRequest;
import com.us.aivstep.dto.ai.WritingAssessmentResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestTemplate;

/**
 * Client for interacting with AI service API.
 * Handles writing assessment requests to external AI service.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class AiServiceClient {
    
    private final RestTemplate restTemplate;
    private final AiServiceProperties aiServiceProperties;
    
    public WritingAssessmentResponse assessWriting(WritingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getWritingAssessmentEndpoint();
        
        log.info("Calling AI service for writing assessment: url={}, provider={}", 
            url, request.getProvider());
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<WritingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<WritingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                WritingAssessmentResponse.class
            );
            
            WritingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("AI service assessment successful: overall_score={}, band_level={}", 
                responseBody.getOverallScore(), responseBody.getOverallBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }
    
    public SpeakingAssessmentResponse assessSpeaking(SpeakingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getSpeakingAssessmentEndpoint();
        
        log.info("Calling AI service for speaking assessment: url={}, provider={}, parts={}", 
            url, request.getProvider(), request.getPartsData().size());
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<SpeakingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<SpeakingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                SpeakingAssessmentResponse.class
            );
            
            SpeakingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("AI service speaking assessment successful: final_score={}, band_level={}", 
                responseBody.getFinalScore(), responseBody.getBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }
    
    /**
     * Assess Flyer writing (Part 7 - Creative Writing) using AI service.
     * Designed for young learners at A2 level.
     */
    public FlyerWritingAssessmentResponse assessFlyerWriting(FlyerWritingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getFlyerWritingAssessmentEndpoint();
        
        log.info("Calling AI service for Flyer writing assessment: url={}, provider={}, wordCount={}", 
            url, request.getProvider(), 
            request.getStudentResponse() != null ? request.getStudentResponse().split("\\s+").length : 0);
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<FlyerWritingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<FlyerWritingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                FlyerWritingAssessmentResponse.class
            );
            
            FlyerWritingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body for Flyer writing");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("Flyer writing AI assessment successful: final_score={}, band_level={}", 
                responseBody.getFinalScore(), responseBody.getBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service for Flyer writing", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }
    
    /**
     * Custom exception for AI service errors.
     */
    public static class AiServiceException extends RuntimeException {
        public AiServiceException(String message) {
            super(message);
        }
        
        public AiServiceException(String message, Throwable cause) {
            super(message, cause);
        }
    }
}
