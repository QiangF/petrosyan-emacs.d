(use-package lsp-mode
  :ensure t
  :config
  (setq lsp-enable-indentation nil)
  (setq lsp-rust-build-on-save t))

(setq read-process-output-max (* 1024 1024))

;; (use-package lsp-jedi
;;   :ensure t
;;   :config
;;   (with-eval-after-load "lsp-mode"
;;     (add-to-list 'lsp-disabled-clients 'pyls)
;;     (add-to-list 'lsp-enabled-clients 'jedi)))

(use-package lsp-ui
  :ensure t
  :hook (lsp . lsp-ui-mode))

;; (use-package helm-lsp
  ;; :ensure t
  ;; :commands helm-lsp-workspace-symbol)

(provide 'language-servers)
