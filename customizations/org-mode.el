(use-package org
  :bind (:map org-mode-map
         ;; ("C-n" . org-cycle)
         ("M-j" . org-shiftright)))

(use-package doct
  :ensure t
  ;;recommended: defer until calling doct
  :commands (doct)
  :bind (("C-c c" . org-capture)))

(setq org-todo-keywords
      '((sequence "TODO" "IN-PROGRESS" "WAITING" "|" "DONE" "CANCELED")))

(setq org-todo-keyword-faces
      '(("TODO" . (:foreground "cyan" :weight bold))
	("STARTED" . "yellow")
        ("CANCELED" . (:foreground "blue" :weight bold))))


(defvar path-org-files "~/code/wiki-org/")
(setq url-user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36")
(setq org-capture-templates
      (doct `(
              ("🌎 Webpage As Entry"
               :keys "w"
               :type plain
               :file ,(concat path-org-files "webentries.org")
               :prepend t
               :empty-lines-after 2
               :headline "Web-Entry"
               :template ""
               :hook ,(defun my/website-to-org-entry ()
                        "Convert clipboard's URL content to org entry."
                        (org-web-tools-insert-web-page-as-entry (org-get-x-clipboard 'PRIMARY)))
               )
              ("✔ To-Do-Item"
               :keys "t"
               :file ,(concat path-org-files "todos.org")
               :template "* TODO %?\n  %i\n  %a"
               :prepend t
               :empty-lines-after 2
               :headline "TODO ITEMS"
               )
              ("🌐 Link"
               :keys "l"
               :file ,(concat path-org-files "links.org")
               :template "* %a %^g\n %?\n %T\n %i"
               :prepend t
               :empty-lines-after 2
               :headline "Links"
               )
              ("📖 Note"
               :keys "n"
               :file ,(concat path-org-files "notes.org")
               :template "* Note %? %^g \n%T"
               :prepend t
               :empty-lines-after 2
               :headline "Notes"
               )
              )
            ))
