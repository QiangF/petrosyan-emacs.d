(use-package all-the-icons
  :ensure t)
;;  M-x all-the-icons-install-fonts

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :config
  (setq doom-modeline-continuous-word-count-modes '(markdown-mode org-mode))
  (setq doom-modeline-indent-info t)
  (setq doom-modeline-lsp t))

(use-package rainbow-delimiters
  :ensure t
  :hook
  ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode))

(use-package ivy
  :ensure t)


(use-package swiper
  :ensure t)

(use-package counsel
  :ensure t
  :bind ("C-x C-f" . counsel-find-file))

(use-package zoom
  :ensure t
  :bind ("C-x C-1" . zoom-mode))

(add-hook 'prog-mode-hook 'hs-minor-mode)
(provide 'appearance)
