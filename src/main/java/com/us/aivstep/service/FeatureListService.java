package com.us.aivstep.service;

import com.us.aivstep.dto.feature.PlusFeatureResponse;
import com.us.aivstep.dto.feature.UpdateFeaturePriceRequest;
import java.util.List;

/**
 * Service interface for feature list management.
 */
public interface FeatureListService {

    /**
     * Retrieves active PLUS features visible to users (role = USER).
     */
    List<PlusFeatureResponse> getPlusFeatures();

    /**
     * Retrieves all PLUS features for admin management.
     */
    List<PlusFeatureResponse> getAllPlusFeatures();

    /**
     * Updates the token_demand (price) for a PLUS feature (Admin only).
     */
    PlusFeatureResponse updateFeaturePrice(UpdateFeaturePriceRequest request);
}
