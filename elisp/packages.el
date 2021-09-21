(use-package yasnippet
  :ensure t
  :hook (after-init . (lambda () (yas-global-mode 1)))
  :custom (yas-wrap-around-region t))

(use-package origami
  :ensure t)

(use-package yasnippet-snippets
  :defer t
  :ensure t)

(use-package company
  :ensure t
  :init (global-company-mode 1)
  :config)

(use-package company-tabnine
  :ensure t
  :hook
  (company-mode
   . (lambda ()
	   (add-to-list 'company-backends #'company-tabnine)))
  :custom
  (company-idle-delay 0)
  (company-show-numbers t))

(use-package syntactic-close
  :ensure t
  :bind ("M-p" . syntactic-close))

(use-package fold-dwim
  :ensure t)

(use-package flycheck
  :ensure t
  :hook (after-init . global-flycheck-mode))

(use-package flyspell
  :ensure t
  :hook ((markdown-mode text-mode LaTeX-mode) . (lambda () (flyspell-mode 1)))
  :init
  (progn
	(setq-default ispell-program-name "aspell")
	(setq-default ispell-dictionary "english")))

(use-package helm
  :ensure t
  :bind
  ("C-x C-f" . helm-find-files)
  ("C-x b" . helm-buffers-list)
  ("M-x" . helm-M-x)
  :init (helm-mode 1))

(use-package helm-company
  :ensure t)

(use-package expand-region
  :ensure t)

(use-package company-quickhelp
  :ensure t
  :defer t
  :custom (company-quickhelp-mode 1)
  :hook global-company-mode)

(use-package tramp
  :ensure t)

(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status))

(use-package zoom
  :ensure t
  :bind ("C-x C-1" . zoom-mode))


(use-package smartparens
  :ensure t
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
  :config
  (require 'smartparens-config)
   ;; markdown
   (defun sp--markdown-skip-asterisk (ms mb me)
	 (save-excursion
	(goto-char mb)
	(save-match-data (looking-at "^\\* "))))
   (sp-with-modes 'markdown-<mode
	 (sp-local-pair "*" "*"
	  :unless '(sp-point-after-word-p sp-point-at-bol-p)
	  :skip-match 'sp--markdown-skip-asterisk)
	 (sp-local-pair "**" "**")
	 (sp-local-pair "_" "_" :unless '(sp-point-after-word-p)))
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

(use-package helm
  :ensure t
  :bind
  ("C-x C-f" . helm-find-files)
  ("C-x b" . helm-buffers-list))


(use-package helm-company
  :ensure t)

(use-package expand-region
  :ensure t)

(use-package company-quickhelp
  :ensure t
  :hook global-company-mode)

(use-package zoom
  :ensure t
  :init (zoom-mode)
  :bind ("C-x C-1" . zoom-mode))

(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status))

(use-package tramp
  :ensure t)

(use-package org
  :ensure t
  :hook (org-mode . toggle-text-mode-auto-fill))

(use-package rainbow-delimiters
  :ensure t
  :hook (after-init . rainbow-delimiters-mode))

(use-package mykie
  :ensure t)

(use-package elmacro
  :ensure t
  :init (elmacro-mode)
  :bind ("<C-m>" . elmacro-show-last-macro))

(use-package multiple-cursors
  :ensure t
  :bind
  ("C-n" . mc/mark-next-like-this)
  ("C-p" . mc/mark-previous-like-this))
(provide 'packages)
