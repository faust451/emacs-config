
(require 'package)
(require 'project)

(setq package-enable-at-startup nil)
(setq package-archives '(("elpa" . "http://tromey.com/elpa/")
			 ("gnu" . "http://elpa.gnu.org/packages/")
			 ("nongnu" . "https://elpa.nongnu.org/nongnu/")
			 ("melpa"  . "https://melpa.org/packages/")
                         ("tromey" . "http://tromey.com/elpa/")
			 ("melpa-stable" . "https://stable.melpa.org/packages/")))


(setq load-path (cons  "~/.emacs.d/customizations/" load-path))
(add-to-list 'load-path "~/.emacs.d/elpa")
(add-to-list 'load-path "~/.emacs.d/libs/")

					;(setq gc-cons-threshold 10000000)
					;(unless package-archive-contents
					;    (package-refresh-contents))

(dolist (package '(use-package keyfreq dash dracula-theme))
  (unless (package-installed-p package)
    (package-install package)))

;; (setq use-package-always-ensure t)

;(use-package orderless
;  :ensure t
;  :custom
;  (setq orderless-skip-highlighting (lambda () selectrum-is-active))
;  (setq selectrum-highlight-candidates-function #'orderless-highlight-matches)
;  (completion-styles '(orderless)))

(use-package flycheck-clj-kondo)

(use-package kbd-mode
  :vc (:url "https://github.com/kmonad/kbd-mode"))

(use-package dracula-theme
  :config
  (progn
    (make-face-unitalic 'font-lock-type-face)
    (make-face-unitalic 'font-lock-builtin-face)))

(use-package winner
  :ensure nil
  :bind* (("C-c l" . winner-undo)
          ("C-c :" . winner-redo)))

(dolist (file '("ui.el"
		"gpg.el"
		"wayland.el"
		"elisp.el"
		"moon-mode.el"
		"org-mode.el"
		"chatgpt"
		"claude.el"
		"ruby.el"
		"go.el"
		"clojure.el"
		"editing.el"
		"init-modes.el"))
  (load file))

;; (setq-default modal-mode t)
(setq-default eldoc-mode -1)

(use-package persistent-scratch
  :init
  (persistent-scratch-autosave-mode 1))

(use-package cider)
;; Codex Completion Package
(use-package magit
  :init
  (setq git-commit-summary-max-length 400)
  :bind
  (:map ctl-x-map
	("m" . magit)
	("y" . magit-checkout)))

(use-package corfu
  :hook (after-init . global-corfu-mode)
  :bind
  (("TAB" . completion-at-point)
   :map corfu-map
   ("C-e" . corfu-next)
   ("C-i" . corfu-previous))
  :custom
  (corfu-auto nil)
  (corfu-count 15)
  (corfu-popupinfo-delay 0)
  (corfu-popupinfo-max-height 20)
  (corfu-popupinfo-max-width 250)
  :init
  (corfu-popupinfo-mode))

(use-package corfu-terminal
  :after corfu
  :config
  (unless (display-graphic-p)
    (corfu-terminal-mode +1)))

(use-package clj-refactor)


;; paredit-backward-barf-sexp
;; paredit-forward-barf-sexp
;; paredit-forward-slurp-sexp

;; (global-set-key (kbd "C-n") 'next-line)
(global-set-key (kbd "C-<return>") 'execute-extended-command)
;; (use-package selectrum-prescient)

;; (use-package selectrum
;;   :config (set-face-attribute 'selectrum-current-candidate nil
;; 			      :foreground "yellow"
;; 			      :background nil)
  
;;   :bind
;;   (:map selectrum-minibuffer-map
;; 	;; ("C-g" . abort-recursive-edit)
;; 	("C-o" . abort-recursive-edit)
;; 	("C-o" . selectrum-select-current-candidate)
;; 	("C-e" . next-line)
;;      	("C-i" . previous-line)))

(use-package orderless
  :custom
  ;; Configure a custom style dispatcher (see the Consult wiki)
  ;; (orderless-style-dispatchers '(+orderless-consult-dispatch orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil) ;; Disable defaults, use our settings
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

(use-package vertico
  :custom
  (vertico-cycle t)
  :bind
  (:map vertico-map
	("C-e" . vertico-next)
	("C-i" . vertico-previous))
  :init
  (vertico-mode))

(savehist-mode 1)

(use-package expand-region)

(require 'dired)
(use-package dired
  :ensure nil
  :bind (
	 :map dired-mode-map
	 ("e" . next-line)
	 ("i" . previous-line)
	 ("o" . dired-find-alternate-file)))

(use-package geiser
  :bind (
	 :map modal-mode-map
	 ("C-," . geiser-pop-symbol-stack)
	 ("C-." . geiser-edit-symbol-at-point)
	 ;; ("C-x" . geiser-eval-definition)
	 ))




;; (load "patch.el")


 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(cider-download-java-sources t)
 '(connection-local-criteria-alist
   '(((:application eshell) eshell-connection-default-profile)
     ((:application tramp)
      tramp-connection-local-default-system-profile
      tramp-connection-local-default-shell-profile)))
 '(connection-local-profile-alist
   '((eshell-connection-default-profile (eshell-path-env-list))
     (tramp-connection-local-darwin-ps-profile
      (tramp-process-attributes-ps-args "-acxww" "-o"
					"pid,uid,user,gid,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
					"-o" "state=abcde" "-o"
					"ppid,pgid,sess,tty,tpgid,minflt,majflt,time,pri,nice,vsz,rss,etime,pcpu,pmem,args")
      (tramp-process-attributes-ps-format (pid . number)
					  (euid . number)
					  (user . string)
					  (egid . number) (comm . 52)
					  (state . 5) (ppid . number)
					  (pgrp . number)
					  (sess . number)
					  (ttname . string)
					  (tpgid . number)
					  (minflt . number)
					  (majflt . number)
					  (time . tramp-ps-time)
					  (pri . number)
					  (nice . number)
					  (vsize . number)
					  (rss . number)
					  (etime . tramp-ps-time)
					  (pcpu . number)
					  (pmem . number) (args)))
     (tramp-connection-local-busybox-ps-profile
      (tramp-process-attributes-ps-args "-o"
					"pid,user,group,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
					"-o" "stat=abcde" "-o"
					"ppid,pgid,tty,time,nice,etime,args")
      (tramp-process-attributes-ps-format (pid . number)
					  (user . string)
					  (group . string) (comm . 52)
					  (state . 5) (ppid . number)
					  (pgrp . number)
					  (ttname . string)
					  (time . tramp-ps-time)
					  (nice . number)
					  (etime . tramp-ps-time)
					  (args)))
     (tramp-connection-local-bsd-ps-profile
      (tramp-process-attributes-ps-args "-acxww" "-o"
					"pid,euid,user,egid,egroup,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
					"-o"
					"state,ppid,pgid,sid,tty,tpgid,minflt,majflt,time,pri,nice,vsz,rss,etimes,pcpu,pmem,args")
      (tramp-process-attributes-ps-format (pid . number)
					  (euid . number)
					  (user . string)
					  (egid . number)
					  (group . string) (comm . 52)
					  (state . string)
					  (ppid . number)
					  (pgrp . number)
					  (sess . number)
					  (ttname . string)
					  (tpgid . number)
					  (minflt . number)
					  (majflt . number)
					  (time . tramp-ps-time)
					  (pri . number)
					  (nice . number)
					  (vsize . number)
					  (rss . number)
					  (etime . number)
					  (pcpu . number)
					  (pmem . number) (args)))
     (tramp-connection-local-default-shell-profile
      (shell-file-name . "/bin/sh") (shell-command-switch . "-c"))
     (tramp-connection-local-default-system-profile
      (path-separator . ":") (null-device . "/dev/null"))))
 '(custom-safe-themes
   '("dcb1cc804b9adca583e4e65755895ba0a66ef82d29464cf89a78b88ddac6ca53"
     "5e3fc08bcadce4c6785fc49be686a4a82a356db569f55d411258984e952f194a"
     "6b6bad9d7a844d5de02761a1bd155869512f47bd6a7b14d799eea5c37f08ead4"
     "ab04c00a7e48ad784b52f34aa6bfa1e80d0c3fcacc50e1189af3651013eb0d58"
     "7153b82e50b6f7452b4519097f880d968a6eaf6f6ef38cc45a144958e553fbc6"
     "30b14930bec4ada72f48417158155bc38dd35451e0f75b900febd355cda75c3e"
     "eb122e1df607ee9364c2dfb118ae4715a49f1a9e070b9d2eb033f1cefd50a908"
     "dea4b7d43d646aa06a4f705a58f874ec706f896c25993fcf73de406e27dc65ba"
     "82225f1fa1e4d3b00c63700f691fc0dc7c9bdab8a996e6a78f451f9a15bd74fc"
     "1b8d67b43ff1723960eb5e0cba512a2c7a2ad544ddb2533a90101fd1852b426e"
     "4cf3221feff536e2b3385209e9b9dc4c2e0818a69a1cdb4b522756bcdf4e00a4"
     "06f0b439b62164c6f8f84fdda32b62fb50b6d00e8b01c2208e55543a6337433a"
     "82d2cac368ccdec2fcc7573f24c3f79654b78bf133096f9b40c20d97ec1d8016"
     "4aee8551b53a43a883cb0b7f3255d6859d766b6c5e14bcb01bed572fcbef4328"
     "a0feb1322de9e26a4d209d1cfa236deaf64662bb604fa513cca6a057ddf0ef64"
     "3a9f65e0004068ecf4cf31f4e68ba49af56993c20258f3a49e06638c825fbfb6"
     "d1cbc62377e87ed73d97af40bf2bff23033bb29c44cc9f15ecbbcbb53fc88095"
     "ac58dc21b4f6ab0e2e31e3bcce38578f32b5f15a53a0ab08ee7118613d87d5fd"
     "cba5ebfabc6456e4bbd68e0394d176161e1db063c6ca24c23b9828af0bdd7411"
     "c7000071e9302bee62fbe0072d53063da398887115ac27470d664f9859cdd41d"
     default))
 '(elfeed-feeds
   '("https://simonwillison.net/atom/everything/"
     "https://eli.thegreenplace.net/feeds/all.atom.xml"
     "https://insideclojure.org/feed.xml"
     "https://clojure-goes-fast.com/blog/atom.xml"
     "https://cuddly-octo-palm-tree.com/feed.xml"
     "https://aartaka.me/rss.xml" "https://pivot-to-ai.com/feed/"
     "https://pivot-to-ai.com/" "https://eidel.io/feed"
     "https://eidel.io/"))
 '(ignored-local-variable-values
   '((eval modify-syntax-entry 43 "'") (eval modify-syntax-entry 36 "'")
     (eval modify-syntax-entry 126 "'")))
 '(package-selected-packages
   '(ag aider better-shell cider clj-decompiler clj-refactor
	clojure-ts-mode company docker-compose-mode doct dracula-theme
	elfeed emojify eshell-vterm expand-region flycheck-clj-kondo
	focus geiser-guile go go-mode gptel guix helm-clojuredocs
	iedit image-dired+ inf-clojure ivy-clojuredocs kbd-mode
	keyfreq lsp-mode magit markdown-mode multi-term
	multiple-cursors nginx-mode orderless org-roam org-web-tools
	paredit perfect-margin persistent-scratch prettier prettier-js
	rjsx-mode rust-mode selectrum-prescient sensitive smartparens
	sway tablist term+ terminal-here treepy typescript-mode verb
	vterm yaml))
 '(package-vc-selected-packages '((kbd-mode :url "https://github.com/kmonad/kbd-mode")))
 '(warning-suppress-types '((comp)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dictionary-word-definition-face ((t (:family "JetBrains" :font "JetBrains Mono Bold 16" :foreground "Lightsteelblue1"))))
 '(font-lock-comment-face ((t (:slant normal))))
 '(font-lock-doc-face ((t (:slant normal))))
 '(font-lock-keyword-face ((t (:slant normal)))))
 (put 'dired-find-alternate-file 'disabled nil)
 (setq backup-directory-alist '(("." . "~/.emacs.d/.saves")))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(ag aider better-shell claude-code clj-decompiler clj-refactor
	company consult-gh corfu-candidate-overlay corfu-terminal djvu
	docker-compose-mode doct dracula-theme eat elfeed emms emojify
	eshell-vterm expand-region flycheck-clj-kondo focus geiser
	geiser-guile ghub gist go go-mode gptel guix helm-clojuredocs
	helm-rails iedit igist imenu-anywhere inf-clojure inf-ruby
	inheritenv ivy-clojuredocs jarchive kbd-mode keyfreq lsp-mode
	multi-term nginx-mode orderless org-roam org-web-tools
	pdf-tools perfect-margin persistent-scratch prettier
	prettier-js projectile-rails rjsx-mode rust-mode
	selectrum-prescient sensitive smartparens sway tablist term+
	terminal-here treepy typescript-mode verb vertico web-mode
	xterm-color yaml))
 '(package-vc-selected-packages
   '((djvu3 :url "https://github.com/dalanicolai/djvu3")
     (djvu :url "git@github.com:dalanicolai/djvu2.el.git")
     (claude-code :url
		  "https://github.com/stevemolitor/claude-code.el"))))
(put 'list-timers 'disabled nil)
