
(setq inhibit-startup-message t) 
(setq initial-scratch-message nil)

(winner-mode 1)


(setq display-buffer-base-action
      '((display-buffer-reuse-mode-window
	 display-buffer-in-previous-window
	 display-buffer-same-window
	 display-buffer-use-some-window
	 display-buffer-pop-up-window)))

(setq display-buffer-alist
      `((,(rx string-start
              "*"
              (or "Help" "ag"))
	 (display-buffer-reuse-window
          display-buffer-pop-up-window))))

(when (window-system)
  (scroll-bar-mode -1)
  (tool-bar-mode -1)
  (menu-bar-mode -1))

(menu-bar-mode -1)
(savehist-mode 1)

(set-cursor-color "steel blue")
(setq use-short-answers t)

;; (set-frame-font "JetBrains Mono" nil t)
(set-face-attribute 'default nil :height 200)

(eval-after-load "faces"
  (progn
    (set-face-background 'mode-line "light slate gray")))

;; (set-face-background 'mode-line "")
   
;; SteelBlue3

;; full path in title bar
(setq-default frame-title-format "%b (%f)")

;; don't pop up font menu
;; no bell
(setq ring-bell-function 'ignore)

(setq split-width-threshold 0)
(load-theme 'dracula t)

(use-package perfect-margin
  :custom
  (perfect-margin-visible-width 150))

;; dict ui

;; (t (:foreground "Lightsteelblue1"))
(use-package dictionary
  :ensure nil
  :custom-face
  (dictionary-word-definition-face
   ((t (:family "JetBrains"
	:font "JetBrains Mono Bold 13"
	:foreground "Lightsteelblue1")))))

(setq recenter-redisplay nil)
