package com.us.aivstep.service.impl;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListItemResponse;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.dto.notebook.AddGrammarToNotebookRequest;
import com.us.aivstep.dto.notebook.AddToNotebookResponse;
import com.us.aivstep.dto.notebook.AddVocabularyToNotebookRequest;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListItemResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.entity.Notebook;
import com.us.aivstep.entity.NotebookEntry;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.Vocabulary;
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.enums.grammar.ContentLabel;
import com.us.aivstep.enums.notebook.NotebookType;
import com.us.aivstep.enums.vocabulary.VocabularyLevel;
import com.us.aivstep.repository.GrammarRepository;
import com.us.aivstep.repository.NotebookEntryRepository;
import com.us.aivstep.repository.NotebookRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.VocabularyRepository;
import com.us.aivstep.service.NotebookService;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class NotebookServiceImpl implements NotebookService {

    private final NotebookRepository notebookRepository;
    private final NotebookEntryRepository notebookEntryRepository;
    private final VocabularyRepository vocabularyRepository;
    private final GrammarRepository grammarRepository;
    private final TopicRepository topicRepository;

    public NotebookServiceImpl(NotebookRepository notebookRepository,
                                NotebookEntryRepository notebookEntryRepository,
                                VocabularyRepository vocabularyRepository,
                                GrammarRepository grammarRepository,
                                TopicRepository topicRepository) {
        this.notebookRepository = notebookRepository;
        this.notebookEntryRepository = notebookEntryRepository;
        this.vocabularyRepository = vocabularyRepository;
        this.grammarRepository = grammarRepository;
        this.topicRepository = topicRepository;
    }

    private Notebook getOrCreateNotebook(Long ownerId, NotebookType type) {
        return notebookRepository.findByOwnerIdAndType(ownerId, type)
            .orElseGet(() -> {
                Notebook nb = Notebook.builder()
                    .ownerId(ownerId)
                    .type(type)
                    .createdAt(new Date())
                    .build();
                return notebookRepository.save(nb);
            });
    }

    @Override
    @Transactional
    public AddToNotebookResponse addVocabularyToNotebook(AddVocabularyToNotebookRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = getOrCreateNotebook(userId, NotebookType.VOCABULARY);

        Long vocabularyId;
        boolean created = false;

        String wordForDuplicateCheck;
        String partOfSpeechForDuplicateCheck;

        if (request.getVocabularyId() != null) {
            Vocabulary existingVocab = vocabularyRepository.findById(request.getVocabularyId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Vocabulary not found"));
            vocabularyId = existingVocab.getId();
            wordForDuplicateCheck = existingVocab.getWord();
            partOfSpeechForDuplicateCheck = existingVocab.getPartOfSpeech();
        } else {
            if (request.getWord() == null || request.getMeaning() == null || request.getDefinition() == null
                || request.getPartOfSpeech() == null || request.getIpa() == null) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "When creating new vocabulary, word, meaning, definition, part_of_speech, ipa are required");
            }
            Long topicId = request.getTopicId();
            if (topicId == null) {
                List<Topic> vocabTopics = topicRepository.findByType(TopicType.VOCABULARY);
                if (vocabTopics.isEmpty()) {
                    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                        "No vocabulary topic found. Please provide topic_id.");
                }
                topicId = vocabTopics.get(0).getId();
            }
            VocabularyLevel level = parseLevel(request.getLevel());
            ContentLabel label = parseContentLabel(request.getLabel());
            Vocabulary vocab = Vocabulary.builder()
                .word(request.getWord().trim())
                .meaning(request.getMeaning().trim())
                .definition(request.getDefinition().trim())
                .topicId(topicId)
                .partOfSpeech(request.getPartOfSpeech().trim())
                .ipa(request.getIpa() != null ? request.getIpa().trim() : "")
                .example(request.getExample() != null ? request.getExample().trim() : null)
                .level(level)
                .label(label != null ? label : ContentLabel.NOTEBOOK)
                .build();
            vocab = vocabularyRepository.save(vocab);
            vocabularyId = vocab.getId();
            wordForDuplicateCheck = request.getWord().trim();
            partOfSpeechForDuplicateCheck = request.getPartOfSpeech().trim();
            created = true;
        }

        if (notebookEntryRepository.existsByNotebookIdAndVocabularyWordAndPartOfSpeech(
            notebook.getId(), wordForDuplicateCheck, partOfSpeechForDuplicateCheck)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Vocabulary with same word and part of speech already in notebook");
        }

        NotebookEntry entry = NotebookEntry.builder()
            .notebookId(notebook.getId())
            .vocabularyId(vocabularyId)
            .grammarId(null)
            .createdAt(new Date())
            .build();
        entry = notebookEntryRepository.save(entry);

        AddToNotebookResponse response = new AddToNotebookResponse();
        response.setEntryId(entry.getId());
        response.setVocabularyId(vocabularyId);
        response.setCreated(created);
        return response;
    }

    @Override
    @Transactional
    public AddToNotebookResponse addGrammarToNotebook(AddGrammarToNotebookRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = getOrCreateNotebook(userId, NotebookType.GRAMMAR);

        Long grammarId;
        boolean created = false;
        String nameForDuplicateCheck;

        if (request.getGrammarId() != null) {
            Grammar existingGrammar = grammarRepository.findById(request.getGrammarId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Grammar not found"));
            grammarId = existingGrammar.getId();
            nameForDuplicateCheck = existingGrammar.getName();
        } else {
            if (request.getName() == null || request.getContent() == null) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "When creating new grammar, name and content are required");
            }
            ContentLabel label = parseContentLabel(request.getLabel());
            Grammar grammar = Grammar.builder()
                .name(request.getName().trim())
                .content(request.getContent().trim())
                .example(request.getExample() != null ? request.getExample().trim() : null)
                .label(label != null ? label : ContentLabel.NOTEBOOK)
                .build();
            grammar = grammarRepository.save(grammar);
            grammarId = grammar.getId();
            nameForDuplicateCheck = request.getName().trim();
            created = true;
        }

        if (notebookEntryRepository.existsByNotebookIdAndGrammarName(notebook.getId(), nameForDuplicateCheck)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Grammar with same name already in notebook");
        }

        NotebookEntry entry = NotebookEntry.builder()
            .notebookId(notebook.getId())
            .vocabularyId(null)
            .grammarId(grammarId)
            .createdAt(new Date())
            .build();
        entry = notebookEntryRepository.save(entry);

        AddToNotebookResponse response = new AddToNotebookResponse();
        response.setEntryId(entry.getId());
        response.setGrammarId(grammarId);
        response.setCreated(created);
        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyListResponse getNotebookVocabularies() {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.VOCABULARY).orElse(null);
        if (notebook == null) {
            VocabularyListResponse empty = new VocabularyListResponse();
            empty.setVocabularies(new ArrayList<>());
            empty.setTotalVocabularies(0);
            empty.setTotalPages(0);
            empty.setCurrentPage(1);
            empty.setPageSize(0);
            return empty;
        }

        List<NotebookEntry> entries = notebookEntryRepository
            .findByNotebookIdAndVocabularyIdIsNotNullOrderByCreatedAtDesc(notebook.getId());
        List<Long> vocabIds = entries.stream()
            .map(NotebookEntry::getVocabularyId)
            .filter(id -> id != null)
            .toList();
        if (vocabIds.isEmpty()) {
            VocabularyListResponse resp = new VocabularyListResponse();
            resp.setVocabularies(new ArrayList<>());
            resp.setTotalVocabularies(0);
            resp.setTotalPages(1);
            resp.setCurrentPage(1);
            resp.setPageSize(0);
            return resp;
        }
        List<Vocabulary> vocabs = vocabularyRepository.findAllById(vocabIds);
        java.util.Map<Long, Vocabulary> vocabMap = vocabs.stream().collect(java.util.stream.Collectors.toMap(Vocabulary::getId, v -> v));

        List<VocabularyListItemResponse> items = new ArrayList<>();
        for (NotebookEntry e : entries) {
            if (e.getVocabularyId() == null) continue;
            Vocabulary v = vocabMap.get(e.getVocabularyId());
            if (v == null) continue;
            items.add(toVocabularyListItem(v, e.getLearnedAt()));
        }

        VocabularyListResponse response = new VocabularyListResponse();
        response.setVocabularies(items);
        response.setTotalVocabularies(items.size());
        response.setTotalPages(1);
        response.setCurrentPage(1);
        response.setPageSize(items.size());
        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarListResponse getNotebookGrammars() {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.GRAMMAR)
            .orElse(null);
        if (notebook == null) {
            GrammarListResponse empty = new GrammarListResponse();
            empty.setGrammars(new ArrayList<>());
            empty.setTotalGrammars(0);
            empty.setTotalPages(0);
            empty.setCurrentPage(1);
            empty.setPageSize(0);
            return empty;
        }

        List<NotebookEntry> entries = notebookEntryRepository
            .findByNotebookIdAndGrammarIdIsNotNullOrderByCreatedAtDesc(notebook.getId());
        List<Long> grammarIds = entries.stream()
            .map(NotebookEntry::getGrammarId)
            .filter(id -> id != null)
            .toList();
        if (grammarIds.isEmpty()) {
            GrammarListResponse resp = new GrammarListResponse();
            resp.setGrammars(new ArrayList<>());
            resp.setTotalGrammars(0);
            resp.setTotalPages(1);
            resp.setCurrentPage(1);
            resp.setPageSize(0);
            return resp;
        }
        List<Grammar> grammars = grammarRepository.findAllById(grammarIds);
        java.util.Map<Long, Grammar> grammarMap = grammars.stream().collect(java.util.stream.Collectors.toMap(Grammar::getId, g -> g));

        List<GrammarListItemResponse> items = new ArrayList<>();
        for (NotebookEntry e : entries) {
            if (e.getGrammarId() == null) continue;
            Grammar g = grammarMap.get(e.getGrammarId());
            if (g == null) continue;
            items.add(toGrammarListItem(g, e.getLearnedAt()));
        }

        GrammarListResponse response = new GrammarListResponse();
        response.setGrammars(items);
        response.setTotalGrammars(items.size());
        response.setTotalPages(1);
        response.setCurrentPage(1);
        response.setPageSize(items.size());
        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyDetailResponse getNotebookVocabularyDetail(Long vocabularyId) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.VOCABULARY)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Notebook not found"));
        NotebookEntry entry = notebookEntryRepository.findByNotebookIdAndVocabularyId(notebook.getId(), vocabularyId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Vocabulary not in notebook"));
        Vocabulary vocab = vocabularyRepository.findById(vocabularyId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Vocabulary not found"));
        VocabularyDetailResponse response = VocabularyDetailResponse.fromEntity(vocab);
        response.setLearnedAt(entry.getLearnedAt());
        response.setNextReviewAt(entry.getLastReviewTime());
        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarDetailResponse getNotebookGrammarDetail(Long grammarId) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.GRAMMAR)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Notebook not found"));
        NotebookEntry entry = notebookEntryRepository.findByNotebookIdAndGrammarId(notebook.getId(), grammarId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Grammar not in notebook"));
        Grammar grammar = grammarRepository.findById(grammarId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Grammar not found"));
        GrammarDetailResponse response = GrammarDetailResponse.fromEntity(grammar);
        response.setLearnedAt(entry.getLearnedAt());
        response.setNextReviewAt(entry.getLastReviewTime());
        return response;
    }

    @Override
    @Transactional
    public void removeVocabularyFromNotebook(Long vocabularyId) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.VOCABULARY)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Notebook not found"));
        NotebookEntry entry = notebookEntryRepository.findByNotebookIdAndVocabularyId(notebook.getId(), vocabularyId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Vocabulary not in notebook"));
        notebookEntryRepository.delete(entry);
    }

    @Override
    @Transactional
    public void removeGrammarFromNotebook(Long grammarId) {
        Long userId = AuthUtil.getCurrentUserId();
        Notebook notebook = notebookRepository.findByOwnerIdAndType(userId, NotebookType.GRAMMAR)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Notebook not found"));
        NotebookEntry entry = notebookEntryRepository.findByNotebookIdAndGrammarId(notebook.getId(), grammarId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Grammar not in notebook"));
        notebookEntryRepository.delete(entry);
    }

    private VocabularyListItemResponse toVocabularyListItem(Vocabulary v, Date learnedAt) {
        VocabularyListItemResponse item = new VocabularyListItemResponse();
        item.setId(v.getId());
        item.setPartOfSpeech(v.getPartOfSpeech());
        item.setIpa(v.getIpa());
        item.setWord(v.getWord());
        item.setMeaning(v.getMeaning());
        item.setDefinition(v.getDefinition());
        item.setExample(v.getExample());
        item.setLevel(v.getLevel() != null ? v.getLevel().name() : null);
        item.setLabel(v.getLabel() != null ? v.getLabel().name() : null);
        item.setTopicId(v.getTopicId());
        item.setLearnedAt(learnedAt);
        item.setNextReviewAt(null);
        return item;
    }

    private GrammarListItemResponse toGrammarListItem(Grammar g, Date learnedAt) {
        GrammarListItemResponse item = new GrammarListItemResponse();
        item.setId(g.getId());
        item.setName(g.getName());
        item.setContent(g.getContent());
        item.setExample(g.getExample());
        item.setLabel(g.getLabel() != null ? g.getLabel().name() : null);
        item.setLearnedAt(learnedAt);
        item.setNextReviewAt(null);
        return item;
    }

    private VocabularyLevel parseLevel(String level) {
        if (level == null || level.isBlank()) return VocabularyLevel.A1;
        try {
            return VocabularyLevel.valueOf(level.trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            return VocabularyLevel.A1;
        }
    }

    private ContentLabel parseContentLabel(String label) {
        if (label == null || label.isBlank()) return ContentLabel.NOTEBOOK;
        try {
            return ContentLabel.valueOf(label.trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            return ContentLabel.NOTEBOOK;
        }
    }
}
