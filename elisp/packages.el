(use-package yasnippet
  :ensure t
  :hook (after-init . (lambda () (yas-global-mode 1)))
  :init (customize-set-variable 'yas-wrap-around-region t))

(use-package yasnippet-snippets
  :defer t
  :ensure t)

(use-package company
  :ensure t
  :init (global-company-mode 1))

(use-package lsp-mode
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
  )

(use-package helm-company
  :ensure t)

(use-package expand-region
  :ensure t)

(use-package company-quickhelp
  :ensure t
  :defer t
  :hook global-company-mode)

(use-package tramp
  :ensure t)

(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status))

(use-package zoom
  :ensure t
  :bind ("C-x C-1" . zoom-mode)
  :hook prog-mode)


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
  ("M-[ M-p" . sp-rewrap-sexp))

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
