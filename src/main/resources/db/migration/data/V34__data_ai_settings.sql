-- Insert available_models setting
INSERT INTO settings(name, value) VALUES ('available_models', '{
  "multimodal": {
    "gemini@gemini-2.5-flash": "true",
    "groq@meta-llama/llama-4-maverick-17b-128e-instruct": "true",
    "groq@meta-llama/llama-4-scout-17b-16e-instruct": "true"
  },
  "text": {
    "gemini@gemini-3.1-flash-lite-preview": "true",
    "gemini@gemma-3-27b-it": "true",
    "groq@llama-3.3-70b-versatile": "true",
    "groq@moonshotai/kimi-k2-instruct": "true",
    "groq@openai/gpt-oss-120b": "true",
    "groq@qwen/qwen3-32b": "true",
    "vllm@qwen3-vl-8b": "true"
  },
  "safeguard": {
    "groq@meta-llama/llama-guard-4-12b": "true"
  }
}'::jsonb);

-- Insert ai_features_config setting
INSERT INTO settings(name, value) VALUES ('ai_features_config', '{
  "vstep-writing": {
    "model_tag": ["multimodal", "text"],
    "default_model": "groq@llama-3.3-70b-versatile",
    "fallback_model": "groq@openai/gpt-oss-120b"
  },
  "vstep-speaking": {
    "model_tag": ["multimodal"],
    "default_model": "gemini@gemini-2.5-flash",
    "fallback_model": "groq@meta-llama/llama-4-maverick-17b-128e-instruct"
  },
  "flyers-writing": {
    "model_tag": ["multimodal"],
    "default_model": "gemini@gemini-2.5-flash",
    "fallback_model": "groq@meta-llama/llama-4-maverick-17b-128e-instruct"
  },
  "flyers-speaking": {
    "model_tag": ["multimodal"],
    "default_model": "gemini@gemini-2.5-flash",
    "fallback_model": "groq@meta-llama/llama-4-maverick-17b-128e-instruct"
  },
  "translation": {
    "model_tag": ["multimodal", "text"],
    "default_model": "groq@llama-3.3-70b-versatile",
    "fallback_model": "groq@openai/gpt-oss-120b"
  },
  "grammar_analysis": {
    "model_tag": ["multimodal", "text"],
    "default_model": "groq@llama-3.3-70b-versatile",
    "fallback_model": "groq@openai/gpt-oss-120b"
  },
  "chatbot": {
    "model_tag": ["multimodal", "text"],
    "default_model": "gemini@gemini-2.5-flash",
    "fallback_model": "groq@meta-llama/llama-4-maverick-17b-128e-instruct"
  },
  "learning_analytics": {
    "model_tag": ["multimodal", "text"],
    "default_model": "gemini@gemini-2.5-flash",
    "fallback_model": "groq@openai/gpt-oss-120b"
  },
  "content_moderation": {
    "model_tag": ["multimodal", "text", "safeguard"],
    "default_model": "groq@meta-llama/llama-guard-4-12b",
    "fallback_model": "groq@moonshotai/kimi-k2-instruct"
  }
}'::jsonb);
