(require 'modal-mode)
(require 'dash)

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
   ("C-c :" . #'start-cider-repl-clj)
   ("C-c u" . #'start-cider-repl-cljs)
   ("C-c y" . #'pop-repl-buffer))
  (:map
   modal-mode-map
   ("M-q" . #'clojure-reindent-defun)
   ("a t" . #'clj-run-tests)))

(use-package cider
  :ensure t
  :pin melpa-stable
  :init
  (setq cider-use-xref t)
  :config
  (add-hook #'clojure-mode-hook #'cider-mode))



(use-package paredit
  :hook ((clojure-mode . paredit-mode))
  :bind
  (:map
   modal-mode-map
   ("M-n" . #'paredit-backward-up)
   ("M-o" . #'paredit-forward-up)))

(defun clj-repl-output-handler (str)
  (when (not (string-suffix-p "=> " str))
    '(message (string-replace "\n" "" str)))
  str)

(setq cider-repl-pop-to-buffer-on-connect nil)

(define-clojure-indent
 (-> 1)
 (->> 1)
 (f/if-let-failed? 1)
 (catch :defn)
 ($ :defn))

(when (boundp 'abbr-map)
  (setq abbr-map '(keymap (?j . "(clj->js $)")
			  (?l . "(js/console.log $)"))))

;; (add-to-list 'comint-output-filter-functions #'clj-repl-output-handler)
(add-hook 'comint-preoutput-filter-functions #'clj-repl-output-handler)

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
