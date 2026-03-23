(require 'modal-mode)
(require 'dash)

(defun clj-find-ns ()
  "Find a namespace with `practitest.frontend.' pre-filled, open its file."
  (interactive)
  (let* ((selected (completing-read "Namespace: " (cider-sync-request:ns-list)
                                    nil nil "practitest.frontend. "))
         (rel-path (replace-regexp-in-string "-" "_" (replace-regexp-in-string "\\." "/" selected)))
         (root (project-root (project-current t)))
         (found (expand-file-name (concat rel-path ".cljs") (concat root "src/cljs"))))
    (if (file-exists-p found)
        (find-file found)
      (message "File not found for: %s" selected))))

(defun clj-run-tests ()
  (interactive)
  (cider-interactive-eval "(run-tests)"
                          nil
			  (cider-defun-at-point 'bounds)
                          (cider--nrepl-pr-request-map)))

(defun start-cider-repl-clj ()
  (interactive)
  (cider-connect-clj '(:host "localhost" :port "7000")))

(defun start-cider-repl-cljs ()
  (interactive)
  (cider-connect-cljs '(:cljs-repl-type shadow
			:host "localhost" :port "7001")))

(defun pop-repl-buffer ()
  (interactive)
  (pop-to-buffer (cider-current-repl nil 'ensure) t))

(defun clojure-reindent-defun ()
  (interactive)
  (paredit-reindent-defun)
  (call-interactively #'clojure-align))

(use-package clojure-mode
  :config
  (setq clojure-align-forms-automatically t)
  (add-hook #'clojure-mode-hook
	    (lambda ()
	      (make-face-unitalic 'font-lock-type-face)
	      (make-face-unitalic 'font-lock-builtin-face)))
  :bind
  (:map
   clojure-mode-map
   ("C-c C-:" . #'start-cider-repl-clj)
   ("C-c C-y" . #'pop-repl-buffer))
  ;; ("C-c C-u" . #'start-cider-repl-cljs)
  (:map
   modal-mode-map
   ("M-q" . #'clojure-reindent-defun)
   ("a t" . #'clj-run-tests)))

(use-package cider
  :ensure t
  :pin melpa-stable
  :bind
  (:map cider-mode-map
	("C-c f" . #'clj-find-ns))
  :init
  (setq cider-ns-code-reload-tool 'tools.namespace)
  (setq cider-use-xref t)
  :config
  (add-hook #'clojure-mode-hook #'cider-mode))

(use-package paredit
  :hook ((clojure-mode . paredit-mode))
  :bind ()
  (:map modal-mode-map
	("SPC" . paredit-recenter-on-sexp)))

(use-package clj-refactor
  :hook ((clojure-mode . clj-refactor-mode))
  :bind
  (:map clj-refactor-map
	("C-c C-l" . cljr-introduce-let)))

(use-package smartparens
  :bind
  (:map modal-mode-map
	("<DEL>" . paredit-backward-delete)
	;; ("l" . sp-backward-up-sexp)
	;; (":" . sp-backward-down-sexp)
	("l" . sp-backward-up-sexp)
	(":" . sp-down-sexp)
	("u" . sp-backward-symbol)
	("y" . sp-forward-symbol)
	("C-o" . sp-newline)
	("C-c y" . sp-wrap-round)
	("C-c o" . sp-forward-slurp-sexp)
	("C-c m" . sp-backward-slurp-sexp)
	("M-o" . sp-end-of-sexp)
	("M-n" . sp-beginning-of-sexp)))

(defun clj-repl-output-handler (str)
  (when (not (string-suffix-p "=> " str))
    '(message (string-replace "\n" "" str)))
  str)

(setq cider-repl-pop-to-buffer-on-connect nil)

(define-clojure-indent
 (-> 0)
 (->> 0)
 (as->> 0)
 (as-> 0)
 (f/if-let-failed? 1)
 (catch :defn)
 ($ :defn))

(setq clojure-indent-style 'always-indent)

(when (boundp 'abbr-map)
  (setq abbr-map '(keymap (?j . "(clj->js $)")
			  (?l . "(js/console.log $)"))))

;; (add-to-list 'comint-output-filter-functions #'clj-repl-output-handler)
(add-hook 'comint-preoutput-filter-functions #'clj-repl-output-handler)
(setq clojure-indent-style 'always-indent)
(setq clojure-indent-style :always-align)    

(add-hook 'clojurescript-mode-hook
	  (lambda ()
	    (setq-local xref-backend-functions '(eglot-xref-backend t))))

(setq eldoc-echo-area-use-multiline-p nil)                                                                                                                                                                                                   
(use-package jarchive
  :ensure t
  :after eglot
  :config
  (jarchive-setup))

;; (setopt inf-clojure-custom-repl-type 'clojure)
;; (setopt inf-clojure-custom-startup (cons "localhost" 5555))


;; (defun paredit-fix-brackets ()
;;   (interactive)
;;   (backward-sexp)
;;   (er/expand-region 2)
;;   (paredit-wrap-sexp)
;;   (backward-char 1)
;;   (er/expand-region 1)
;;   (paredit-splice-sexp))

;; (defun reagent-to-uix ()
;;   (interactive)
;;   (paredit-fix-brackets)
;;   (forward-char 1)
;;   (insert "$ "))

;; (defun fix-test ()
;;   (interactive)
;;   (paredit-backward-up)
;;   (re-search-forward "\\$" (line-end-position))
;;   (delete-char -1)
;;   (re-search-forward ":" (line-end-position))
;;   (er/mark-symbol)
;;   (let* ((s (buffer-substring (region-beginning) (region-end)))
;; 	 (lst (split-string s "\\."))
;; 	 (tag (car lst))
;; 	 (opts (cdr lst)))
;;     (kill-region (region-beginning) (region-end))
;;     (paredit-backward-up)
;;     (forward-char)
;;     (insert "d/")
;;     (insert (string-replace ":" "" tag))
;;     (insert (format " {:class \"%s\"}"
;; 		    (string-join opts " ")))))
