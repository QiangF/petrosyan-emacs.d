;;; package --- Summary

;;; Commentary:
;;; Major-mode specific bindings

;;; Code:
(use-package rust-mode
  :ensure t)

(use-package projectile
  :ensure t
  :hook (prog-mode . projectile-mode))

(use-package rustic
  :ensure t
  :config
  (key-chord-define rustic-mode-map ".i" (lambda () (interactive) (insert ".into()")))
  (key-chord-define rustic-mode-map ".c" (lambda () (interactive) (insert ".clone()")))
  (key-chord-define rustic-mode-map ".t" (lambda () (interactive) (insert ".to_owned()")))
  (key-chord-define rustic-mode-map ".m" (lambda () (interactive) (insert ".map()")))
  (key-chord-define rustic-mode-map ".e" (lambda () (interactive) (insert ".expect(\"Valid\")")))
  :bind
  (:map rustic-mode-map
        ("M-j" . lsp-ui-imenu)
        ("M-?" . lsp-find-references)
        ("C-c C-c l" . flycheck-list-errors)
        ("C-r" . lsp-execute-code-action)
        ("C-c C-c r" . lsp-rename)
        ("C-c C-c q" . lsp-workspace-restart)
        ("C-c C-c Q" . lsp-workspace-shutdown)
        ("C-c C-c s" . lsp-rust-analyzer-status)
        ("C-c C-c C-l" . rustic-cargo-lints))
  :custom
  (rustic-format-on-save t)
  :hook ((rustic-mode . tree-sitter-hl-mode)))


(use-package cargo-mode                 ;TODO sane bindings
  :ensure t
  :hook
  (rust-mode . cargo-minor-mode))

(use-package cargo-transient
  :ensure t
  :custom
  (cargo-transient-buffer-name-function 'project-prefixed-buffer-name))

(use-package logview
  :ensure t)

(use-package kotlin-mode
  :ensure t)

(use-package yaml-mode
  :ensure t
  :defer 10
  :hook (yaml-mode . whitespace-mode))

(use-package json-mode
  :ensure t
  :config (setq js-indent-level 2))

(use-package flymake-hadolint
  :ensure t
  :hook (dockerfile-mode . flymake-hadolint-setup))

(use-package ccls
  :ensure t)

(use-package dockerfile-mode
  :ensure t)

(use-package tex
  :ensure auctex
  :defer 10
  :config
  (setq reftex-label-alist '((nil ?e nil "~\\eqref{%s}" nil nil)))
  (setq reftex-plug-into-AUCTeX t)
  (add-hook 'tex-mode-hook (function (lambda () (setq ispell-parser 'tex))))
  (defun undollar ()
    (interactive)
    "Remove the obsolete LaTeX $ math mode delineation "
    (if (texmathp)
        (progn (save-excursion (search-backward "$")
                               (delete-char 1)
                               (insert "\\("))
               (save-excursion(search-forward "$")
                              (backward-delete-char 1)
                              (insert "\\)")))
      ((search-forward "$")
       (backward-delete-char 1)
       (insert "\\(")
       (search-forward "$")
       (backward-delete-char 1)
       (insert "\\)"))))
  (setq TeX-source-correlate-mode t
        TeX-source-correlate-start-server t)
  (setcar (cdr (assoc 'output-pdf TeX-view-program-selection)) "Okular")
  :hook (LaTeX-mode
         . (lambda ()
             (progn
               (TeX-add-symbols '("eqref" TeX-arg-ref (ignore)))
               (setq TeX-electric-math t)
               (turn-on-reftex)))
         )
  :bind ("s-u" . undollar))

(add-hook 'LaTeX-mode-hook 'toggle-text-mode-auto-fill)
(add-hook 'LaTeX-mode-hook 'aggressive-indent-mode)

(add-hook 'emacs-lisp-mode-hook 'company-mode)


(use-package cdlatex
  :ensure t
  :bind
  (:map cdlatex-mode-map
        ("(" . LaTeX-insert-left-brace)
        ("[" . LaTeX-insert-left-brace)
        ("{" . LaTeX-insert-left-brace)
        ;; ("s-]" . org-ref-helm-insert-ref-link)
        ;; ("s-[" . org-ref-helm-insert-label-link)
        )
  :custom
  (cdlatex-paired-parens "")
  (cdlatex-use-dollar-to-ensure-math nil))

(use-package elpy
  :ensure t
  :init
  (elpy-enable)
  :hook
  ((python-mode . tree-sitter-hl-mode))
  :config
  :bind (:map elpy-mode-map ("M-q" . elpy-format-code)))

(use-package elpygen
  :ensure t)

(use-package nix-mode
  :ensure t)

(use-package qml-mode
  :ensure t
  :hook (qml-mode . (yas-activate-extra-mode 'qml-mode)))

(use-package company-qml
  :ensure t)

(use-package nix-mode
  :ensure t)
(provide 'major-modes)
