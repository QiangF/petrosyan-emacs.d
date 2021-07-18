(use-package lsp-mode
  :ensure t)

(use-package lsp-jedi
  :ensure t
  :requires lsp-mode
  :after lsp-mode
  :config
  (with-eval-after-load "lsp-mode"
    (add-to-list 'lsp-disabled-clients 'pyls)
    (add-to-list 'lsp-enabled-clients 'jedi)))


