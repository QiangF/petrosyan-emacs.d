;;; package --- Summary
;;; Commentary:
;;; General purpose packages.

;;; Code:
(when first-run (alert "Installing advanced packages"))

(use-package company
  :ensure t
  :defer t
  :bind
  (("C-f" . consult-company))
  :hook
  (prog-mode . company-mode)
  :custom
  (company-idle-delay 60 "Not a huge fan of it interrupting my work")
  (company-insertion-triggers nil "Not a huge fan of it holding TAB hostage either")
  (company-show-quick-access t nil nil "needed for company-tabnine"))

(use-package smerge-mode
  :ensure t
  :defer t
  :custom
  (smerge-command-prefix (kbd "M-m"))
  :bind
  (:map smerge-mode-map
        ("M-<down>" . smerge-keep-lower)
        ("M-<up>" . smerge-keep-upper)
        ("C-c C-c" . smerge-keep-current)))

(use-package apheleia
  :ensure t
  :hook
  (prog-mode . apheleia-mode))

(use-package crdt
  :ensure t
  :config
  (setq crdt-use-tuntox 'confirm))

(use-package org-tree-slide
  :ensure t
  :config
  (defun org-toggle-emphasis ()
    "Toggle hiding/showing of org emphasize markers."
    (interactive)
    (if org-hide-emphasis-markers
        (set-variable 'org-hide-emphasis-markers nil)
      (set-variable 'org-hide-emphasis-markers t)))
  (define-key org-mode-map (kbd "C-c e") 'org-toggle-emphasis)
  )

(use-package company-try-hard
  :ensure t
  :defer t
  :bind
  (("C-S-f" . company-try-hard)))

(use-package ansi-color
  :defer t
  :ensure t)

(use-package aggressive-indent
  :ensure t
  :bind (("C-x <C-tab>" . aggressive-indent-mode))
  :hook ((emacs-lisp-mode rust-mode) . aggressive-indent-mode))

(use-package async
  :ensure t)

(use-package git-grep
  :ensure t
  :defer t
  :commands (git-grep git-grep-repo)
  :bind (("C-c g g" . git-grep)
         ("C-c g r" . git-grep-repo)))

(use-package vmd-mode
  :defer t
  :ensure t)

(use-package company-tabnine
  :ensure t
  :defer t
  :hook
  (org-mode
   . (lambda ()
       (add-to-list 'company-backends #'company-tabnine)))
  :custom
  (company-show-numbers t)
  (company-tabnine-context-radius 7500)
  (company-tabnine-context-radius-after 3000)
  (company-tabnine-max-restart-count 3)
  (company-tabnine-no-continue nil))

(use-package coverlay
  :ensure t
  :defer t)


(use-package flycheck
  :ensure t
  :defer t
  :hook (after-init . global-flycheck-mode))

(use-package flyspell
  :ensure t
  :defer t
  :hook ((markdown-mode text-mode LaTeX-mode) . flyspell-mode)
  :custom
  (flyspell-issue-message-flag nil)
  :init
  (setq-default ispell-program-name "aspell")
  (setq-default ispell-dictionary "english")
  (setq-default flyspell-issue-message-flag nil))

(add-hook 'prog-mode-hook 'flyspell-prog-mode)

(use-package string-inflection
  :ensure t
  :bind (("M-C" . string-inflection-upcase)
         ("M-c" . string-inflection-camelcase)
         ("C-M-c" . string-inflection-all-cycle)))

(use-package dabbrev
  :ensure t
  :bind (("M-SPC" . dabbrev-expand)))

(use-package expreg
  :ensure t)

(use-package company-quickhelp
  :ensure t
  :defer t
  :hook global-company-mode)

(use-package tramp
  :ensure t)

(use-package smartparens
  :ensure t
  :defer t
  :diminish smartparens-mode
  :init (smartparens-global-mode)
  :bind
  ("M-<backspace>" . sp-backward-kill-sexp)
  ("M-[ M-[" . sp-backward-slurp-sexp)
  ("M-] M-]" . sp-forward-slurp-sexp)
  ("M-[ M-]" . sp-backward-barf-sexp)
  ("M-] M-[" . sp-forward-barf-sexp)
  ("M-] M-p" . sp-unwrap-sexp)
  ("M-[ M-p" . sp-rewrap-sexp)
  :custom
  (sp-autoinsert-pair nil "Don't like it")
  (sp-autoskip-closing-pair "Even worse than autoinsert")
  (sp-wrap-entire-symbol 'globally)
  :config
  (require 'smartparens-config)
  ;; haskell
  (add-to-list 'sp-no-reindent-after-kill-modes 'haskell-mode)
   ;;; org-mode
  (defun sp--org-skip-asterisk (ms mb me)
    (or (and (= (line-beginning-position) mb)
             (eq 32 (char-after (1+ mb))))
        (and (= (1+ (line-beginning-position)) me)
             (eq 32 (char-after me)))))

  (defun sp--org-inside-LaTeX (id action context)
    (org-inside-LaTeX-fragment-p))

  (sp-with-modes 'org-mode
    (sp-local-pair "*" "*"
                   :unless '(sp-point-after-word-p sp--org-inside-LaTeX sp-point-at-bol-p)
                   :skip-match 'sp--org-skip-asterisk)
    (sp-local-pair "/" "/"
                   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
    (sp-local-pair "~" "~"
                   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
    (sp-local-pair "=" "="
                   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
    (sp-local-pair "\\[" "\\]")
    (sp-local-pair "\\(" "\\)")
    (sp-local-pair "\emph{" "}")))


(use-package company-quickhelp
  :ensure t
  :defer t
  :hook global-company-mode)

(use-package magit-popup
  :ensure t
  :demand t)

(use-package magit
  :ensure t
  :defer t
  :bind ("C-x g" . magit-status)
  :custom
  (magit-section-visibility-indicator '("…" . t))
  :custom-face
  (magit-diff-added ((t (:extend t :foreground "#22aa22"))))
  (magit-diff-their-highlight ((t (:inherit magit-diff-added-highlight)))))

(use-package magit-todos
  :ensure t
  :defer t
  :hook (magit-mode . magit-todos-mode))

(use-package abridge-diff
  :ensure t
  :hook
  (magit-mode . abridge-diff-mode))

  (use-package org
    :ensure t
    :hook (org-mode . toggle-text-mode-auto-fill)
    :chords ((".." . 'full-stop))
    :custom
    (org-edit-src-auto-save-idle-delay 3)
    (org-edit-src-turn-on-auto-save t)
    (org-export-backends '(ascii html icalendar latex man md odt org texinfo))
    (org-export-creator-string "Aleksandr Petrosyan")
    (org-export-in-background t))



(use-package editorconfig
  :ensure t)

(use-package hydra
  :ensure t)

(use-package use-package-hydra
  :ensure t)

(use-package elmacro
  :ensure t
  :init (elmacro-mode))

(use-package multiple-cursors
  :ensure t
  :defer t
  :bind
  ("<C-m>" . multicursor/body)
  :hydra
  (multicursor (:hint nil)
               "
_m_: mark-more-like-this-extended (use arrow keys)
_a_: mark-all"
               ("m" mc/mark-more-like-this-extended)
               ("a" mc/mark-all-dwim)))

(use-package drag-stuff
  :ensure t
  :hook
  (prog-mode . drag-stuff-mode)
  :bind ("C-t" . hydra-drag-stuff/body)
  :hydra
  (hydra-drag-stuff (:hint nil)
                    "
_s_: tranpose s-exp       _<up>_: drag stuff up
_p_: transpose paragraph  _<down>_: drag stuff down
_w_: transpose word       _<left>_: drag left (word)
_c_: transpose chars      _<right>_: drag right (word)

_._: correct
_C-._: Check
"
                    ("<up>"  drag-stuff-up)
                    ("<down>" drag-stuff-down)
                    ("<right>" drag-stuff-right)
                    ("<left>" drag-stuff-left)
                    ("." flyspell-auto-correct-word)
                    ("C-." ispell-word)
                    ("s" sp-transpose-sexp)
                    ("w" transpose-words)
                    ("c" transpose-chars)
                    ("p" transpose-paragraphs)))

(provide 'packages)
;;; packages.el ends here
