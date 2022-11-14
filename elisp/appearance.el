;;; package --- Summary  -*- lexical-binding: t; -*-

;;; Commentary:
;; None

;;; Code:
(use-package all-the-icons
  :ensure t)
;;  M-x all-the-icons-install-fonts

(use-package all-the-icons-dired
  :ensure t
  :hook ((dired-mode) . all-the-icons-dired-mode))

(use-package all-the-icons-ivy
  :init (add-hook 'after-init-hook 'all-the-icons-ivy-setup))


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
  :ensure t
  :custom
  (ivy-mode t)
  :bind
  (:map ivy-minibuffer-map
        ("M-SPC" . ivy-call)
        ("C-SPC" . ivy-immediate-done)
        ("M-<up>" . ivy-previous-history-element)
        ("M-<down>" . ivy-next-history-element)
        ("C-w" . ivy-kill-ring-save)))

(use-package tree-sitter
  :ensure t
  :custom
  (global-tree-sitter-mode t))

(use-package paradox
  :ensure t
  :init (paradox-enable)
  :custom
  (paradox-github-token t))

(use-package beacon
  :ensure t
  :hook (after-init . beacon-mode))

(use-package swiper
  :ensure t)

(use-package counsel
  :ensure t
  :bind ("C-x C-f" . counsel-find-file))

(use-package hideshow
  :ensure t
  :bind (("M-S-<f1>" . hs-hide-all)
         ("S-<f1>" . hs-show-all)))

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

(defun ansi-colourise ()
  "Apply ANSI colour escape sequences.  Useful for Iroha logs."
  (interactive)
  (ansi-color-apply-on-region (point-min) (point-max)))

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

(add-hook 'prog-mode-hook (lambda () (prettify-symbols-mode 1)))
(add-hook 'org-mode-hook (lambda () (prettify-symbols-mode 1)))



(use-package eshell-git-prompt
  :ensure t
  :config (eshell-git-prompt-use-theme 'multiline2))

(use-package eshell-syntax-highlighting
  :after eshell-mode
  :ensure t
  :config
  ;; Enable in all Eshell buffers.
  (eshell-syntax-highlighting-global-mode +1))

(use-package vterm
  :ensure t)

(use-package eshell-toggle
  :ensure t
  :custom
  (eshell-toggle-size-fraction 3)
  (eshell-toggle-use-projectile-root t)
  (eshell-toggle-run-command nil)
  (eshell-toggle-init-function #'eshell-toggle-init-ansi-term)
  :bind
  ("M-`" . eshell-toggle))

(use-package visual-fill-column
  :ensure t)

(defun toggle-transparency ()
  "Toggle transparency on main Emacs frame."
  (interactive)
  (let ((alpha (frame-parameter nil 'alpha)))
    (set-frame-parameter
     nil 'alpha
     (if (eql (cond ((numberp alpha) alpha)
                    ((numberp (cdr alpha)) (cdr alpha))
                    ;; Also handle undocumented (<active> <inactive>) form.
                    ((numberp (cadr alpha)) (cadr alpha)))
              100)
         '(85 . 50) '(100 . 100)))))

(global-set-key (kbd "C-c t") 'toggle-transparency)
(toggle-transparency)

(use-package org-superstar
  :ensure t
  :hook
  (org-mode . org-superstar-mode))

(add-hook 'prog-mode-hook 'hs-minor-mode)
(provide 'appearance)
;;; appearance.el ends here
