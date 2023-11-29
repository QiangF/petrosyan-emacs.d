;;; package --- Summary  -*- lexical-binding: t; -*-

;;; Commentary:
;; None

;;; Code:
(notify-send "Tweaking appearance")

(use-package all-the-icons
  :ensure t)

(use-package paradox
  :ensure t
  :config (paradox-enable)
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


(use-package app-monochrome-dark-theme
  :ensure t
  :elpaca (:host github :repo "Greybeard-Entertainment/app-monochrome" :branch "barba"))

(use-package app-monochrome-light-theme
  :ensure t
  :defer t
  :elpaca (:host github :repo "Greybeard-Entertainment/app-monochrome" :branch "barba"))

(use-package olivetti
  :ensure t
  :bind
  ("C-<f11>" . olivetti-mode)
  ("C-S-<f11>" . variable-pitch-mode))

(use-package scopeline
  :ensure t
  :delight
  :after tree-sitter
  :config (add-hook 'tree-sitter-mode-hook #'scopeline-mode))

(use-package org-modern
  :ensure t
  :config
  (global-org-modern-mode))

(use-package highlight-indent-guides
  :ensure t
  :delight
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

(use-package rainbow-delimiters
  :ensure t
  :hook
  ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode)
  :custom-face
  (rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
  (rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
  (rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))

(use-package consult
  :ensure t
  :bind
  ("C-s" . consult-line)
  ("<f2>" . switch-to-minibuffer-or-consult-mode-command)
  ("C-S-s" . consult-line-multi))

(use-package consult-company
  :after consult
  :ensure t)

(use-package vertico
  :ensure t
  :config (vertico-mode 1))

(use-package marginalia
  :ensure t
  :bind (:map minibuffer-local-map
              ("s-a" . marginalia-cycle)
			  ("M-a" . marginalia-cycle))
  :config
  (marginalia-mode))

(use-package consult-eglot
  :ensure t
  :after consult
  :bind
  ("C-M-s" . consult-eglot-symbols))

(use-package vertico-posframe
  :ensure t
  :after vertico
  :config (vertico-posframe-mode 1))

(use-package embark
  :ensure t
  :bind
  ("<f1>" . embark-act))

(use-package embark-consult
  :ensure t)

(use-package all-the-icons-completion
  :ensure t
  :hook (marginalia-mode . all-the-icons-completion-marginalia-setup))

(use-package tree-sitter
  :ensure t
  :hook
  (tree-sitter-after-on . tree-sitter-hl-mode)
  :custom
  (global-tree-sitter-mode t))

(use-package tree-sitter-langs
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
  :delight
  :init (which-key-mode))

(use-package capf-autosuggest
  :ensure nil
  :after company
  :hook ((eshell-mode . capf-autosuggest-mode)))

(use-package fold-dwim
  :ensure t)

(use-package solaire-mode
  :ensure t)

(use-package diff-hl
  :ensure t
  :after magit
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
  :after eshell-mode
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


(add-hook 'prog-mode-hook 'display-line-numbers-mode)

(provide 'appearance)
;;; appearance.el ends here
