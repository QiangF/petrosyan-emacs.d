;;; package --- Summary  -*- lexical-binding: t; -*-

;;; Commentary:
;; None

;;; Code:
(when first-run (alert "Installing appearance-enhancing packages"))

(use-package all-the-icons
  :ensure t)

(when first-run (all-the-icons-install-fonts t))

(use-package paradox
  :ensure t
  :init (paradox-enable)
  :custom
  (paradox-github-token t))

;;  M-x all-the-icons-install-fonts

(use-package all-the-icons-dired
  :ensure t
  :hook ((dired-mode) . all-the-icons-dired-mode))

(use-package undo-tree
  :ensure t
  :custom
  (undo-tree-save-history nil)
  (undo-tree-visalizer-timestamps t))

(use-package fancy-compilation
  :ensure t
  :hook ((prog-mode . fancy-compilation-mode)))

(use-package olivetti
  :ensure t
  :bind
  ("C-<f11>" . olivetti-mode))

(use-package scopeline
  :ensure t
  :after tree-sitter
  :config (add-hook 'tree-sitter-mode-hook #'scopeline-mode))

(use-package org-modern
  :ensure t
  :hook
  (org-mode . org-modern-mode))

(use-package highlight-indent-guides
  :ensure t
  :hook (prog-mode . highlight-indent-guides-mode)
  :custom
  (highlight-indent-guides-method 'bitmap)
  (highlight-indent-guides-responsive 'stack)
  :custom-face
  (highlight-indent-guides-character-face ((t (:foreground "light gray"))))
  (highlight-indent-guides-stack-character-face ((t (:foreground "white"))))
  (highlight-indent-guides-top-character-face ((t (:foreground "white"))))
  :config
  (setq highlight-indent-guides-auto-enabled nil)
  (set-face-background 'highlight-indent-guides-odd-face "darkred")
  (set-face-background 'highlight-indent-guides-even-face "dimgray")
  (set-face-foreground 'highlight-indent-guides-character-face "dimgray"))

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
  ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode)
  :custom-face
  (rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
  (rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
  (rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))

;; (use-package helm
;;   :ensure t
;;   :bind
;;   ("C-x C-f" . helm-find-files)
;;   ("<f2>" . helm-M-x)
;;   ("M-x" . helm-M-x)
;;   ("C-s" . helm-occur)
;;   ("C-x b" . helm-buffers-list))

(use-package consult
  :ensure t
  :bind
  ("C-s" . consult-line)
  ("<f1>" . consult-imenu))

(use-package consult-company
  :ensure t)

(use-package vertico
  :ensure t
  :init (vertico-mode 1))

(use-package marginalia
  :ensure t
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  :config
  (marginalia-mode))


(use-package vertico-posframe
  :ensure t
  :init (vertico-posframe-mode 1))

(use-package all-the-icons-completion
  :ensure t)

(use-package tree-sitter
  :ensure t
  :hook
  (tree-sitter-after-on . tree-sitter-hl-mode)
  :custom
  (global-tree-sitter-mode t))

(use-package tree-sitter-langs
  :ensure t)

(use-package tree-sitter-ispell
  :ensure t)

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion))))
  (orderless-matching-styles '(orderless-initialism orderless-literal)))

(use-package flycheck-posframe
  :ensure t
  :after flycheck
  :config (add-hook 'flycheck-mode-hook #'flycheck-posframe-mode))

(use-package zoom
  :ensure t
  :bind ("C-x C-1" . zoom-mode))

(use-package which-key
  :ensure t
  :init (which-key-mode))

(use-package capf-autosuggest
  :ensure t
  :hook ((eshell-mode . capf-autosuggest-mode)))

(use-package alert
  :ensure t
  :custom
  (alert-default-style 'libnotify))

(use-package all-the-icons-completion
  :ensure t
  :init
  (all-the-icons-completion-mode))

(use-package fold-dwim
  :ensure t)

(use-package diff-hl
  :ensure t
  :hook (prog-mode . diff-hl-mode)
  :config
  (add-hook 'magit-pre-refresh-hook 'diff-hl-magit-pre-refresh)
  (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh))

(defun ansi-colourise ()
  "Apply ANSI colour escape sequences.  Useful for Iroha logs."
  (interactive)
  (when (fboundp 'ansi-color-apply-on-region)
    (ansi-color-apply-on-region (point-min) (point-max))))

(setq prettify-symbols-alist
      '(("lambda" . ?λ)
        ("->" . ?→)
        ("->>" . ?↠)
        ("=>" . ?⇒)
        ("/=" . ?≠)
        ("!=" . ?≠)
        ("==" . ?≡)
        ("<=" . ?≤)
        (">=" . ?≥)))

(add-hook 'prog-mode-hook 'prettify-symbols-mode)
(add-hook 'org-mode-hook 'prettify-symbols-mode)

(use-package eshell-git-prompt
  :ensure t
  :config (eshell-git-prompt-use-theme 'multiline2))

(use-package rainbow-mode
  :ensure t)

(use-package eshell-syntax-highlighting
  :after eshell-mode
  :ensure t
  :config
  ;; Enable in all Eshell buffers.
  (eshell-syntax-highlighting-global-mode +1))

(defun toggle-transparency ()
  "Toggle transparency on main Emacs frame."
  (interactive)
  (let ((alpha (frame-parameter nil 'alpha)))
    (set-frame-parameter
     nil 'alpha
     (if (eql (cond ((numberp alpha) alpha)
                    ((numberp (cdr alpha)) (cdr alpha))
                    ;; Also handle undocumented (<active> <inactive>) form.
                    ((numberp (cadr alpha)) (cadr alpha))) 100)
         '(85 . 50)
       '(100 . 100)))))


(use-package org-superstar
  :ensure t
  :hook
  (org-mode . org-superstar-mode))

(add-hook 'prog-mode-hook 'hs-minor-mode)
(add-hook 'prog-mode-hook 'display-line-numbers-mode)

(provide 'appearance)
;;; appearance.el ends here
