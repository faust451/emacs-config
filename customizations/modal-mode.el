;;; -*- lexical-binding: t; -*

(require 'dash)
(require 'modal-mode-fns)
(require 'expand-region)

(provide 'modal-mode)



;(one-window-p)

(defvar utils-map
  '(
    (?d . save-all)
    (?s . isearch-forward-symbol-at-point)
    (?\C-\: . project-find-file)))

(defvar movements-map
  '(
    (?\k . beginning-of-buffer)
    (?\. . end-of-buffer)
    (?\, . scroll-down-line)
    (?\h . scroll-up-line)

    (?e . next-line)
    (?i . previous-line)
    (?u . paredit-backward)
    (?y . paredit-forward)
    (?o . forward-char)
    (?n . backward-char)
    (?l . backward-up-list)
    (?\: . down-list)
    ;; (?l . sp-beginning-of-sexp)		;
    ;; (?\: . sp-end-of-sexp)
    ))

(defvar mark-map
  '(
    (?r . er/mark-inside-pairs)
    (?a . er/mark-outside-pairs)
    (?e . er/mark-method-call)
    (?s . er/mark-symbol)
    (?g . mark-line)))

(defvar foo `(a b c))

(defvar common-keys-mode-map
  `(
    (?\C-o . newline-and-indent)
     (?\C-0 . winner-undo)
     (?\C-9 . winner-redo)))

 
(defvar modal-mode-map
  `(keymap
    ,@movements-map
    (?g . modal-take)
    (?\  . modal-copy)
    (?a keymap
 	(?l . jump-last-edit)
 	(?a . jump-prev-edit)
 	(?o . comment-line))
    (?c . x-abbr-ins)
    (?\C-d . dired-default)
    (?t . switch-modal-to-insert)
    (?3 . insert-quotes)
    (?\C-? . ignore)
    ;; (?\C-m . winner-undo)

    (tab . other-window)
    (?f . copy-symbol)
    (?\\ . split-window-right)
    
    (?r . replace-char)
    (?w . x-insert-char)

    (?\C-b . x-abbr-expand-wrap-region)
    (?\C-p . x-join-line)
    (?\C-9 . paredit-wrap-sexp)
    (?p . copy-line)
    (?\C-l . yank-and-indent)
    (?\C-u . yank-down-line)
    (?\C-y . yank-up-line)
    (?\C-j . replace-at-point)
    ,@utils-map
    ,@common-keys-mode-map

    (?\C-q . undo)
    (?\C-f . undo-redo)
    (?\C-\\ . project-find-file)
    (?\C-\: . project-find-file)
    (?\C-n . execute-extended-command)
    (?\C-e . switch-to-buffer)
    (?\C-i . switch-other-buffer)
    
    (remap keymap (self-insert-command . ignore))
    (,meta-prefix-char keymap
		       (?q . indent-region))
    (,meta-prefix-char keymap
		       (?u . insert-newline-down)
		       (?y . insert-newline-up))
    
    (?q . set-mark-command)))

(defvar insert-mode-map
  `(keymap
    (?\C-i . company-complete)
    (?\C-m . upper-case-next-char)
    (?( . insert-brackets-b)
    (?\[ . insert-brackets-a)
    (?\{ . insert-brackets-c)
    (?\C-l . yank-and-indent)
    (?\C-t . switch-insert-to-modal)
    (,meta-prefix-char keymap ,@movements-map)
    ,@common-keys-mode-map))

(defvar base-cmd-map
  `(keymap
    (,meta-prefix-char keymap ,@movements-map)
 ))

(define-minor-mode insert-mode
  "Insert mode"
  :lighter " I"
  :keymap insert-mode-map
  (if insert-mode
      (progn
	(send-string-to-terminal "\033[5 q"))))
;; '(setq cursor-type 'box)
(define-minor-mode base-cmd-mode
  "Insert mode"
  :lighter " B"
  :keymap base-cmd-map)

(define-minor-mode modal-mode
  "Modal mode"
  :lighter " M"
  ;;:global nil 
  :keymap modal-mode-map
  (if modal-mode
      (send-string-to-terminal "\033[0 q")
      '(setq cursor-type 'box)))

;; (advice-add 'keyboard-quit :before 'switch-to-modal)
