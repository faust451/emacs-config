
;; (add-hook 'eaf-mode-hook 'x-eglot-prepare)

(use-package eaf
  :load-path "~/.emacs.d/site-lisp/emacs-application-framework"
  :custom
					; See https://github.com/emacs-eaf/emacs-application-framework/wiki/Customization
  (eaf-browser-continue-where-left-off t)
  (eaf-browser-enable-adblocker t)
  (browse-url-browser-function 'eaf-open-browser)
  :config
  (setq eaf-start-python-process-when-require nil)
  (setq eaf-webengine-default-zoom 1.5)
  (setq eaf-wm-name "stumpwm")
  (push "stumpwm" eaf-wm-focus-fix-wms)
  (eaf-bind-key insert_or_open_link_new_buffer "l" eaf-browser-keybinding)
  (eaf-bind-key insert_or_scroll_up "e" eaf-browser-keybinding)
  (eaf-bind-key insert_or_scroll_down "i" eaf-browser-keybinding)) 

(add-hook 'eaf-mode-hook (lambda ()
			   (modal-mode -1)
			   (message "in eaf-mode")))


(defun browse-web (url)
  (interactive "MUrl: ")
  (with-environment-variables
      (("LD_LIBRARY_PATH" "/home/moon/.guix-profile/lib"))
    (eaf-open-browser url)))

(defun open-url ()
  (interactive)
  (browse-web (browse-url-url-at-point)))

(defun google (q)
  (interactive "MGoogle: ")
  (browse-web (concat "google.com/search?q=" q)))

(provide 'browser)
