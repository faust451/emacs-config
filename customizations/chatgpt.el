(setq gptai-model "text-curie-001") 
(setq gptai-username "Anton")
(setq gptai-api-key "")


(use-package aider
  :config
  (setq aider-args '("--model" "gemini"))
  (setenv "GEMINI_API_KEY" ""))

(use-package gptel
  :config
  (setq
   gptel-model 'gemini-2.5-pro-exp-03-25
   gptel-backend (gptel-make-gemini "Gemini"
                   :key (getenv "GEMINI_KEY")
                   :stream t)))


;; (getenv "OPENAI_KEY")
