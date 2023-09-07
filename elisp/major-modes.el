;;; package --- Summary

;;; Commentary:
;;; Major-mode specific bindings

;;; Code:
(notify-send "Installing language-specific packages\na.k.a. major modes")

(use-package org
  :ensure t
  :elpaca nil
  :config
  (defun full-stop ()
    "Produce a full stop, fill column and save file."
    (interactive)
    (insert ".")
    (if (eolp)
        (progn
          (org-fill-paragraph)
          (save-buffer)
          (insert " "))
      (progn
        (save-excursion (capitalize-word 1))
        (insert " ")
        (forward-char 1)))))



(use-package dap-mode
  :ensure nil
  :elpaca nil
  ;; :hook (dap-stopped . (lambda (arg) (call-interactively #'dap-hydra)))
  :config
  (dap-ui-mode)
  (dap-ui-controls-mode)
  (require 'dap-cpptools)
  (require 'dap-gdb-lldb)

  (dap-register-debug-template
   "Rust::GDB Run Configuration"
   (list :type "gdb"
         :request "launch"
         :name "GDB::Run"
         :gdbpath "rust-gdb"
         :target nil
         :cwd nil)))

(use-package eglot
  :ensure t)

;; (use-package eglot-x
;;   :ensure t
;;   :config
;;   (with-eval-after-load 'eglot (require 'eglot-x)))

(use-package flycheck-eglot
  :ensure t
  :after (flycheck eglot)
  :config
  (global-flycheck-eglot-mode 1))

(use-package rust-mode
  :ensure t
  :chords
  (:map rust-mode-map
        ("TT" . (lambda () (interactive) (insert "todo!()")))
        ("#d" . (lambda () (interactive) (insert "#[derive(")))
        ("#m" . (lambda () (interactive) (insert "#[must_use]")))
        ("#i" . (lambda () (interactive) (insert "#[inline]")))
        ("ok" . my:rust:ok))
  :custom
  (lsp-rust-analyzer-macro-expansion-method 'rustic-analyzer-macro-expand)
  :hook
  (rust-mode . eglot-ensure)
  :bind
  (:map rust-mode-map
        ("C-<down-mouse-1>" . xref-find-definitions-at-mouse)
        ("C-c C-c r" . eglot-rename)
        ("C-<return>" . eglot-code-actions)
        ("M-<return>" . my:rust:doc)
        ("C-c i f" . my:rust:fn)
        ("C-c p" . my:rust:pub)))

(use-package rust-ts-mode
  :ensure nil
  :elpaca nil
  :chords
  :bind
  (:map rust-ts-mode-map
        ("C-<down-mouse-1>" . xref-find-definitions-at-mouse)
        ("C-S-<down-mouse-1>" . xref-find-definitions-other-window)
        ("M-<down-mouse-1>" . xref-find-references)
        ("C-c C-c r" . eglot-rename)
        ("C-<return>" . eglot-code-actions))
  :hook
  (rust-ts-mode . eglot-ensure))



(use-package projectile
  :ensure t
  :hook (prog-mode . projectile-mode))

(use-package tide
  :ensure t
  :after (typescript-mode company flycheck)
  :hook ((typescript-mode . tide-setup)
         (typescript-mode . tide-hl-identifier-mode)
         (before-save . tide-format-before-save)))


;; (defun my-query-when-save ()
;;   "Set `buffer-save-without-query' to nil for this buffer."
;;   (setq buffer-save-without-query nil))

;; (add-hook 'rustic-mode-hook #'my-query-when-save)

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
  :config (setq js-indent-level 2)
  :bind (:map json-mode-map ("M-q" . json-pretty-print-buffer)))

(use-package flymake-hadolint
  :ensure t
  :hook (dockerfile-mode . flymake-hadolint-setup))

(use-package dockerfile-mode
  :ensure t)

(defun insert-math-env ()
  "Insert the new and fancy \(\) pair."
  (interactive)
  (insert "\\(")
  (save-excursion
    (insert "\\)")))

(use-package tex
  :elpaca nil
  :ensure auctex
  :defer 10
  :hook (tex-mode . (lambda () (setq ispell-parser 'tex)))
  :config
  (defvar reftex-label-alist)
  (defvar reftex-plug-into-AUCTeX)
  (defvar ispell-parser)
  (setq reftex-label-alist '((nil ?e nil "~\\eqref{%s}" nil nil)))
  (setq reftex-plug-into-AUCTeX t)

  (defun undollar ()
    "Remove the obsolete LaTeX $ math mode delineation."
    (interactive)
    (if (texmathp)
        (progn (save-excursion (search-backward "$")
                               (delete-char 1)
                               (insert "\\("))
               (save-excursion(search-forward "$")
                              (backward-delete-char 1)
                              (insert "\\)")))
      (progn (search-forward "$")
             (backward-delete-char 1)
             (insert "\\(")
             (search-forward "$")
             (backward-delete-char 1)
             (insert "\\)"))))

  ;; (setcar (cdr (assoc 'output-pdf TeX-view-program-selection)) "Okular")
  :hook (LaTeX-mode
         . (lambda ()
             (progn
               (TeX-add-symbols '("eqref" TeX-arg-ref (ignore)))
               (setq TeX-electric-math t)
               (turn-on-reftex)))
         )
  ;; :hook (LaTeX-mode . toggle-text-mode-auto-fill)
  :bind
  ("s-u" . undollar)
  ("$" . insert-math-env)
  :custom
  (TeX-source-correlate-mode t)
  (TeX-source-correlate-start-server t))

(use-package cdlatex
  :ensure t
  :bind
  (:map cdlatex-mode-map
        ("(" . LaTeX-insert-left-brace)
        ("[" . LaTeX-insert-left-brace)
        ("{" . LaTeX-insert-left-brace)
        ("½" . my:LaTeX-insert-frac)
        ("⅓" . my:LaTeX-insert-frac)
        ("¼" . my:LaTeX-insert-frac)
        ("⅕" . my:LaTeX-insert-frac)
        ("⅖" . my:LaTeX-insert-frac)
        ("⅗" . my:LaTeX-insert-frac)
        ("⅘" . my:LaTeX-insert-frac)
        ("⅙" . my:LaTeX-insert-frac)
        ("⅐" . my:LaTeX-insert-frac)
        ("⅛" . my:LaTeX-insert-frac)
        ("⅔" . my:LaTeX-insert-frac)
        ("$" . insert-math-env)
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
  :after elpy
  :ensure t)

(use-package nix-mode
  :ensure t)

(provide 'major-modes)
;;; major-modes.el ends here
