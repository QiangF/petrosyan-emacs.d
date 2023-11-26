;;; package --- Summary  -*- lexical-binding: t; -*-
;;; Commentary:
;;; General purpose packages.

;;; Code:
(notify-send "Installing regular packages")


(use-package company
  :ensure t
  :defer t
  :bind
  (("C-f" . consult-company))
  :hook
  (prog-mode . company-mode)
  :custom
  (company-idle-delay 60 "Not a huge fan of it interrupting my work")
  (company-insertion-triggers nil "Not a huge fan of it holding TAB hostage either"))

;; THE SHITTY MERGE MODE
;; FUCK YOU FUCK YOU FUCK YOU FUCK YOU!!!
(use-package smerge-mode
  :ensure nil
  :elpaca nil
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
  :delight
  :hook
  (rust-mode . apheleia-mode))

(use-package disposable-key
  :ensure t
  :elpaca
  (:host github
		 :repo "Greybeard-Entertainment/disposable-key"
		 :branch "barba")
  :bind
  ("<f6>" . disposable-key-bind)
  ("<f7>" . disposable-key-bind)
  ("<f8>" . disposable-key-bind)
  ("<f9>" . disposable-key-bind)
  ;; f10 -- menu most DEs
  ;; f11 -- full-screen. Why would you want that IDK, but it doesn't hurt anyone
  ("<f12>" . disposable-key-bind)
  ("C-x M-r" . disposable-key-force-rebind))

(use-package dirvish
  :ensure t
  :init
  (dirvish-override-dired-mode))

(use-package rmsbolt
  :ensure t)

;; Problematic
;(use-package jinx
;  :defer t
;  :config
;  (jinx--load-module)
;  (make-thread #'(lambda()(jinx--mod-dict "any-lang") "my/jinx-init"))
;  :hook (emacs-startup . global-jinx-mode)
;  :bind (("M-$" . jinx-correct)
;         ("C-M-$" . jinx-languages)))

(use-package crdt
  :ensure t
  :config
  (setq crdt-use-tuntox 'confirm))

(use-package color-identifiers-mode
  :ensure t
  :delight
  :hook (emacs-lisp-mode . color-identifiers-mode)
  :hook (python-mode . color-identifiers-mode)
  :hook (rust-ts-mode . color-identifiers-mode))

(use-package helpful
  :ensure t
  :bind
  ("C-h" . helpful-hydra/body)
  :hydra
  (helpful-hydra
   (:hint "Help, press one of the following highlighted keys to get a kind of help that you think you need")
   ("f" helpful-command "Function or Command")
   ("s" helpful-symbol "Symbol, anything that is bound to a name")
   ("m" helpful-macro "Macro (for elisp devs)")
   ("v" helpful-variable "Variable")
   ("k" helpful-key "Function bound to key")
   ("p" helpful-at-point "Elisp symbol at point")))

(use-package electric-operator
  :ensure t
  :hook (rust-mode . electric-operator-mode)
  :hook (python-mode . electric-operator-mode))

(use-package org-tree-slide
  :ensure t
  :config
  (defun org-toggle-emphasis ()
    "Toggle hiding/showing of org emphasis markers."
    (interactive)
    (if org-hide-emphasis-markers
        (set-variable 'org-hide-emphasis-markers nil)
      (set-variable 'org-hide-emphasis-markers t)))
  (define-key org-mode-map (kbd "C-c e") 'org-toggle-emphasis))

(use-package company-try-hard
  :ensure t
  :defer t
  :bind
  (("C-S-f" . company-try-hard)))

(use-package ansi-color
  :defer t
  ;; Built-in
  :ensure nil
  :elpaca nil)

(use-package aggressive-indent
  :ensure t
  :delight
  :bind (("C-x <C-tab>" . aggressive-indent-mode))
  :hook ((emacs-lisp-mode rust-mode LaTeX-mode) . aggressive-indent-mode))

(use-package async
  :ensure t)

(use-package git-grep
  :ensure t
  :defer t
  :after projectile
  :commands (git-grep git-grep-repo)
  :bind (("C-c g g" . git-grep)
         ("C-c g r" . git-grep-repo)
         ("C-c g s" . consult-git-grep)))

(use-package vmd-mode
  :defer t
  :ensure t)

(use-package coverlay
  :ensure t
  :defer t)


(use-package flycheck
  :ensure t
  :defer t
  :hook (after-init . global-flycheck-mode)
  :bind
  ("C-c C-x C-c" . flycheck-hydra/body)
  :hydra
  (flycheck-hydra (:hint nil)
                  "
_c_: Check buffer     _X_: Disable checker
_n_: Next Error       _S_: Select checker
_p_: Previous error   _C-c_: Consult flycheck
_e_: Explain error
"
                  ("c" flycheck-buffer)
                  ("S" flycheck-select-checker)
                  ("n" flycheck-next-error)
                  ("p" flycheck-previous-error)
                  ("e" flycheck-explain-error-at-point)
                  ("X" flycheck-disable-checker)
                  ("C-c" consult-flycheck)))

(use-package consult-flycheck
  :after consult
  :ensure t)

(use-package string-inflection
  :ensure t
  :bind (("M-C" . string-inflection-upcase)
         ("M-c" . string-inflection-camelcase)
         ("C-M-c" . string-inflection-all-cycle)))

(use-package dabbrev
  :ensure nil
  :elpaca nil
  :bind (("M-SPC" . dabbrev-expand)))

(use-package expreg
  :ensure t)

(use-package tramp
  :ensure nil
  :elpaca nil)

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
  (sp-autoskip-closing-pair "Even worse than auto-insert")
  (sp-wrap-entire-symbol 'globally)
  :config
  (require 'smartparens-config)
  ;;; Haskell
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
  :after company
  :defer t
  :hook global-company-mode)

(use-package magit-section
  :ensure t)

(use-package magit
  :ensure t
  :defer t
  :bind ("C-x g" . magit-status)
  :custom
  (magit-section-visibility-indicator '("…" . t))
  :custom-face
  (magit-diff-added ((t (:extend t :foreground "#22aa22"))))
  (magit-diff-their-highlight ((t (:inherit magit-diff-added-highlight)))))

(use-package difftastic
  :ensure t
  :config
  (eval-after-load 'magit-diff
    '(transient-append-suffix 'magit-diff '(-1 -1)
       [("D" "Difftastic diff (dwim)" difftastic-magit-diff)
        ("S" "Difftastic show" difftastic-magit-show)])))

(use-package magit-popup
  :ensure t
  :after magit
  :demand t)

(use-package magit-todos
  :ensure t
  :defer t
  :after magit
  :hook (magit-mode . magit-todos-mode))

(use-package abridge-diff
  :ensure t
  :hook
  (magit-mode . abridge-diff-mode))

(use-package org
  :ensure nil
  :elpaca nil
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


(use-package elmacro
  :ensure t
  :delight
  :config (elmacro-mode))

(use-package multiple-cursors
  :ensure t
  :defer t
  :init
  (define-key input-decode-map [?\C-m] (kbd "<C-m>"))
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
  :delight
  :hook
  (prog-mode . drag-stuff-mode)
  :bind ("C-t" . hydra-drag-stuff/body)
  :hydra
  (hydra-drag-stuff (:hint nil)
                    "
_s_: transpose s-exp       _<up>_: drag stuff up
_p_: transpose paragraph  _<down>_: drag stuff down
_w_: transpose word       _<left>_: drag left (word)
_c_: transpose chars      _<right>_: drag right (word)

_C-._: Check
"
					("<up>"  drag-stuff-up)
                    ("<down>" drag-stuff-down)
                    ("<right>" drag-stuff-right)
                    ("<left>" drag-stuff-left)
                    ("C-." ispell-word)
                    ("s" sp-transpose-sexp)
                    ("w" transpose-words)
                    ("c" transpose-chars)
                    ("p" transpose-paragraphs)))

(use-package key-quiz
  :ensure t)

(provide 'packages)
;;; packages.el ends here

;; Local Variables:
;; jinx-local-words: "DEs Difftastic Greybeard Petrosyan barba devs dwim emph"
;; End:
