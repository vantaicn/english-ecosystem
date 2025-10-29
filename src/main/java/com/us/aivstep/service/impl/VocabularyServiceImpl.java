package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.VOCABULARY_NOT_FOUND;

import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.entity.Vocabulary;
import com.us.aivstep.repository.VocabularyRepository;
import com.us.aivstep.service.VocabularyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class VocabularyServiceImpl implements VocabularyService {

    private final VocabularyRepository vocabularyRepository;

    @Autowired
    public VocabularyServiceImpl(VocabularyRepository vocabularyRepository) {
        this.vocabularyRepository = vocabularyRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyDetailResponse getVocabularyDetail(Long id) {
        Vocabulary vocabulary = vocabularyRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, VOCABULARY_NOT_FOUND));
        return VocabularyDetailResponse.fromEntity(vocabulary);
    }
}
