package com.us.aivstep.service.impl;

import com.us.aivstep.dto.feature.PlusFeatureResponse;
import com.us.aivstep.dto.feature.UpdateFeaturePriceRequest;
import com.us.aivstep.entity.FeatureList;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.repository.FeatureListRepository;
import com.us.aivstep.service.FeatureListService;
import java.time.Instant;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of FeatureListService for plus feature management.
 */
@Service
public class FeatureListServiceImpl implements FeatureListService {

    private final FeatureListRepository featureListRepository;

    public FeatureListServiceImpl(FeatureListRepository featureListRepository) {
        this.featureListRepository = featureListRepository;
    }

    @Override
    public List<PlusFeatureResponse> getPlusFeatures() {
        return featureListRepository.findByIsPlusTrueAndIsActiveTrueAndRole(ERole.USER)
            .stream()
            .map(this::toResponse)
            .toList();
    }

    @Override
    public List<PlusFeatureResponse> getAllPlusFeatures() {
        return featureListRepository.findByIsPlusTrue()
            .stream()
            .map(this::toResponse)
            .toList();
    }

    @Override
    @Transactional
    public PlusFeatureResponse updateFeaturePrice(UpdateFeaturePriceRequest request) {
        FeatureList feature = featureListRepository.findByCode(request.getCode())
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Feature not found: " + request.getCode()));

        if (!Boolean.TRUE.equals(feature.getIsPlus())) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, "Only PLUS features can have their price updated");
        }

        feature.setTokenDemand(request.getTokenDemand());
        feature.setUpdatedAt(Instant.now());
        featureListRepository.save(feature);

        return toResponse(feature);
    }

    private PlusFeatureResponse toResponse(FeatureList feature) {
        return PlusFeatureResponse.builder()
            .code(feature.getCode())
            .name(feature.getName())
            .description(feature.getDescription())
            .tokenDemand(feature.getTokenDemand())
            .isActive(feature.getIsActive())
            .build();
    }
}
