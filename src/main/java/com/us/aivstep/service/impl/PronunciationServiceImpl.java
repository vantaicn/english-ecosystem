package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.PRONUNCIATION_NOT_FOUND;

import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.entity.Pronunciation;
import com.us.aivstep.repository.PronunciationRepository;
import com.us.aivstep.service.PronunciationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class PronunciationServiceImpl implements PronunciationService {

    private final PronunciationRepository pronunciationRepository;

    @Autowired
    public PronunciationServiceImpl(PronunciationRepository pronunciationRepository) {
        this.pronunciationRepository = pronunciationRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public PronunciationDetailResponse getPronunciationDetail(Long id) {
        Pronunciation pronunciation = pronunciationRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_NOT_FOUND));
        return PronunciationDetailResponse.fromEntity(pronunciation);
    }
}
