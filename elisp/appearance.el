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

(add-hook 'prog-mode-hook 'hs-minor-mode)
(provide 'appearance)
