package com.us.aivstep.service;

/**
 * Service for deducting tokens from user account when using PLUS features.
 */
public interface TokenDeductionService {

    /**
     * Deducts tokens from the current user's account based on the feature's token_demand.
     * Does nothing if the feature has token_demand = 0 or the feature is not found.
     * Throws 402 if the user has insufficient tokens.
     *
     * @param aiFeatureKey the AI feature config key (e.g. "vstep-writing", "chatbot")
     */
    void deductTokens(String aiFeatureKey);
}
