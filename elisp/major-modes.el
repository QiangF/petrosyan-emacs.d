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

(use-package markdown-mode
  :ensure t)

(use-package eglot
  :ensure t
  :bind
  ("C-c C-c r" . eglot-rename)
  ("C-<return>" . eglot-code-actions))

(use-package solidity-mode
  :ensure t)

(use-package solidity-flycheck
  :ensure t
  :config
  (setq solidity-flycheck-solium-checker-active t))

(use-package eglot-x
  :ensure t
  :elpaca
  (:host github
		 :repo "nemethf/eglot-x"
		 :branch "master")
  
  :config
  (with-eval-after-load 'eglot (require 'eglot-x)
						(eglot-x-setup)))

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
		("M-<return>" . my:rust:doc)
		("C-c i i" . my:rust:impl)
		("C-c i f" . my:rust:fn)
		("C-c i t" . my:rust:test)
		("C-c i o" . my:rust:ok)
		("C-c p" . my:rust:pub))
  :hook
  (rust-ts-mode . aggressive-indent-mode))

(use-package projectile
  :ensure t
  :hook (prog-mode . projectile-mode))

(use-package tide
  :ensure t
  :after (typescript-mode company flycheck)
  :hook ((typescript-mode . tide-setup)
         (typescript-mode . tide-hl-identifier-mode)
         (before-save . tide-format-before-save)))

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
  "Surround the selected region with \\( and \\) in LaTeX, or inserts the pair \\(\\) if no region is active."
  (interactive)
  (if (region-active-p)
      (let ((start (region-beginning))
            (end (region-end)))
        (goto-char end)
        (insert "\\)")
        (goto-char start)
        (insert "\\("))
    (insert "\\(\\)")))


(use-package tex
  :ensure auctex
  :elpaca nil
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
  ((python-mode . python-ts-mode))
  :config
  :bind (:map elpy-mode-map ("M-q" . elpy-format-code)))

(use-package elpygen
  :after elpy
  :ensure t)

(use-package nix-mode
  :ensure t)

(provide 'major-modes)
;;; major-modes.el ends here
