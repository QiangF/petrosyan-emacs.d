;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:
(let ((file-name-handler-alist nil))
  (setq gc-cons-threshold 10000000000)
(defalias 'yes-or-no-p 'y-or-n-p)
(require 'package)
(setq-default tab-width 4)
(add-to-list 'package-archives
		 '("melpa" . "http://melpa.org/packages/") t)


(when (boundp 'package-pinned-packages)
  (setq package-pinned-packages
	  '((org-plus-contrib . "org"))))

(package-initialize)


(setq make-backup-files nil)
(global-auto-composition-mode t)
(tool-bar-mode -1)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(setenv "PATH" "/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/Library/Apple/usr/bin:/Library/TeX/texbin")

(setq kill-buffer-query-functions
	  (delq 'process-kill-buffer-query-function
			kill-buffer-query-functions))
(global-unset-key (kbd "M-w"))
(global-set-key (kbd "M-w w") 'kill-ring-save)
(global-set-key (kbd "M-w q") 'kill-region)
(global-set-key (kbd "M-w e") 'yank)
(global-set-key (kbd "<C-i>") 'indent-for-tab-command)
(global-set-key (kbd "C-v") 'nil)
(bind-key "C-z" 'repeat)


(eval-when-compile
  (require 'use-package))

(use-package diminish
  :ensure t)

(use-package autorevert
  :ensure t
  :diminish)

(use-package eldoc
  :ensure t
  :diminish)

(use-package bind-key
  :ensure t)


(use-package key-chord
  :ensure t)

(use-package use-package-ensure-system-package
  :ensure t)

(use-package bind-chord
  :ensure t)

(use-package kbd-mode
  :load-path "~/.config/emacs/elisp")

(use-package use-package-chords
  :ensure t
  :config (key-chord-mode 1))

(use-package flycheck
  :ensure t
  :hook (after-init . global-flycheck-mode))

(use-package esup
  :ensure t
  :pin melpa
  :commands (esup))

(use-package flyspell
  :ensure t
  :defer 5
  :hook ((markdown-mode text-mode LaTeX-mode) . (lambda () (flyspell-mode 1)))
  :init
  (progn
	(setq-default ispell-program-name "aspell")
	(setq-default ispell-dictionary "english")))

;; ;; ;; todo split off into a different file.

(use-package yasnippet
  :ensure t
  :defer 5
  :diminish yas-global-mode
  :mode ("/\\.emacs\\.d/snippets/" . snippet-mode)
  :init
  (custom-set-variables
   '(yas-global-mode 1))
  :config
  (custom-set-variables
   '(yas-verbosity 3)
   '(yas-wrap-around-region t)
   '(yas-use-menu 'abbreviate)))



;; ;; Time savers
(use-package yasnippet-snippets
  :defer t
  :ensure t)

(add-to-list 'exec-path "/usr/local/bin/")
(add-to-list 'exec-path "/Library/TeX/texbin/")



;; ;; Company

(use-package company
  :ensure t
  :diminish
  :commands company-mode
  :hook ((prog-mode LaTeX-mode org-mode) . company-mode)
  :config
 (custom-set-variables
 '(company-idle-delay 3)
 '(company-show-numbers t)
 '(company-echo-delay 2)
 '(company-minimum-prefix-length 3)
 '(company-selection-wrap-around t)
 '(company-show-numbers t)
 '(company-transformers
   '(company-sort-by-occurrence
	 company-sort-by-backend-importance ))))

(use-package helm-company
  :ensure t
  )

(eval-after-load 'company
  '(progn
     (define-key company-mode-map (kbd "C-:") 'helm-company)
     (define-key company-active-map (kbd "C-:") 'helm-company)))

(use-package company-tabnine
  :ensure t
  :config
  (defun tabnine () (interactive)
		 (add-to-list 'company-backends #'company-tabnine)
		 (message "tabnine enabled")))


(use-package yaml-mode
  :ensure t
  :defer 10)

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


(use-package doom-themes
  :ensure t
  :config
  ;; Global settings (defaults)
  (setq doom-themes-enable-bold t
		doom-themes-enable-italic t)
  (load-theme 'doom-acario-dark t)
  (doom-themes-visual-bell-config)
	(doom-themes-neotree-config)
  (doom-themes-org-config))

(use-package company-lsp
  :ensure t
  :config (push 'company-lsp company-backends))

(use-package expand-region
  :ensure t)

(use-package ccls
  :ensure t)

(use-package company-quickhelp
  :ensure t
  :defer t
  :hook global-company-mode)

 (use-package smartparens
   :ensure t
   :diminish smartparens-mode
   :init (smartparens-global-mode)
   :bind
   ("M-<backspace>". sp-backward-kill-sexp)
   ("M-H-<backspace>" . sp-kill-sexp)
   ("M-[ M-[" . sp-backward-slurp-sexp)
   ("M-] M-]" . sp-forward-slurp-sexp)
   ("M-[ M-]" . sp-backward-barf-sexp)
   ("M-] M-[" . sp-forward-barf-sexp)
   ("M-] M-p" . sp-unwrap-sexp)
   ("M-[ M-p" . sp-rewrap-sexp)
   :config
   (require 'smartparens-config)
   ;; markdown
   (defun sp--markdown-skip-asterisk (ms mb me)
	 (save-excursion
	(goto-char mb)
	(save-match-data (looking-at "^\\* "))))
   (sp-with-modes 'markdown-<mode
	 (sp-local-pair "*" "*"
	  :unless '(sp-point-after-word-p sp-point-at-bol-p)
	  :skip-match 'sp--markdown-skip-asterisk)
	 (sp-local-pair "**" "**")
	 (sp-local-pair "_" "_" :unless '(sp-point-after-word-p)))
   ;; haskell
   (add-to-list 'sp-no-reindent-after-kill-modes 'haskell-mode)
   ;;; org-mode
   (defun sp--org-skip-asterisk (ms mb me)
	 (or (and (= (line-beginning-position) mb)
		   (eq 32 (char-after (1+ mb))))
	  (and (= (1+ (line-beginning-position)) me)
		   (eq 32 (char-after me)))))
   (defun sp--org-inside-LaTeX (id action context)
	 (org-inside-LaTeX-fragment-p))
   (sp-with-modes 'org-mode
	 (sp-local-pair "*" "*"
	  :unless '(sp-point-after-word-p sp--org-inside-LaTeX sp-point-at-bol-p)
	  :skip-match 'sp--org-skip-asterisk)
	 (sp-local-pair "/" "/" :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
	 (sp-local-pair "~" "~" :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
	 (sp-local-pair "=" "=" :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
	 (sp-local-pair "\\[" "\\]")
	 (sp-local-pair "\\(" "\\)")
	 (sp-local-pair "\emph{" "}")))

 (use-package drag-stuff
   :ensure t
   :config (drag-stuff-global-mode 1)
   :bind
   ("<s-up>" . drag-stuff-up)
   ("<s-down>" . drag-stuff-down)
   ("<s-left>" . drag-stuff-left)
   ("<s-right>" . drag-stuff-right)
   )


(defun sudo-save ()
  "Save the BUFFER with sudo permissions."
  (interactive)
  (if (not buffer-file-name)
	  (write-file (concat "/sudo:root@localhost:"
						  (ido-read-file-name "File:")))
	(write-file (concat "/sudo:root@localhost:"
						buffer-file-name))))

(use-package tramp
  :ensure t)

(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status))

(use-package zoom
  :ensure t
  :bind ("C-x C-1" . zoom-mode))

(use-package which-key
  :ensure t
  :diminish
  :hook (after-init . which-key-mode))

(use-package evil
  :ensure t)

(use-package lsp-jedi
  :ensure t
  :config
  (with-eval-after-load "lsp-mode"
    (add-to-list 'lsp-disabled-clients 'pyls)
    (add-to-list 'lsp-enabled-clients 'jedi)))

(use-package lsp-mode
  :ensure t
  :hook
  (sh-mode . lsp)
  (python-mode . lsp)
  (c++-mode . lsp))

(use-package lsp-ui
  :ensure t
  :config
  (custom-set-variables
   '(lsp-ui-doc-enable nil)))



;; (use-package cquery
;;   :ensure t
;;   :disabled
;;   :config (setq cquery-executable "/usr/local/bin/cquery"))

;; (use-package ccls
;;   :ensure t
;;   :disabled
;;   :config (setq ccls-executable "/usr/local/bin/ccls"))


(use-package rainbow-delimiters
  :ensure t
  :hook ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode))

(defun add-semicolon-at-end ()
  "Insert semicolon at the end of a line."
	(interactive)
	(move-end-of-line 1)
	(insert ";"))

(use-package mykie
  :ensure t)

;; (key-chord-define c++-mode-map ";;" 'add-semicolon-at-end)

(defun bsd-style-braces (beg end)
  "Insert a BSD-style brace at function body.  BEG END."
  (interactive "r")
  (let ((x nil))
	(when mark-active
	(progn
	  (kill-region beg end)
	  (setq x 1)))
	  (progn
	(move-end-of-line 1)
	(c-indent-line-or-region nil nil)
	(insert "{")
	(newline nil 1)
	(newline nil 1)
	(insert "}")
	(c-indent-line-or-region nil nil)
	(forward-line -1)
	(c-indent-line-or-region nil nil)
	(when x (yank) (setq kill-ring (cdr kill-ring))))))


(add-hook 'tex-mode-hook (function (lambda () (setq ispell-parser 'tex))))

(add-hook 'org-mode-hook 'visual-line-mode)

;; ;; We live in the 21-st century.
(define-key input-decode-map "\C-i" [C-i])
(define-key input-decode-map "\C-m" [C-m])
(define-key input-decode-map "\C-[" [C-\[])

;; ;; Main keybinds for C++
;; (define-key c++-mode-map (kbd "<C-[>") 'bsd-style-braces)
;; (define-key c-mode-map (kbd "<C-[>") 'bsd-style-braces)
;; (define-key c++-mode-map (kbd "C-;") 'add-semicolon-at-end)
;; (define-key c-mode-map (kbd "C-;") 'add-semicolon-at-end)

;; ;; Global Keybindings for ``very'' useful stuff
;; (global-set-key (kbd "<f5>") 'compile)
;; (global-set-key (kbd "s-<backspace>")'kill-whole-line)
;; (global-set-key (kbd "s-v") 'yank-and-pop-kill-ring)
;; (global-set-key (kbd "s-w") 'kill-this-buffer)
;; (global-set-key (kbd "s-k") 'local-set-key)
;; (global-set-key (kbd "M-SPC") 'dabbrev-expand)


;; (use-package py-autopep8
;;   :ensure t
;;   :bind
;;   :hook (python-mode . py-autopep8-enable-on-save))




(use-package elmacro
  :ensure t
  :config (elmacro-mode)
  :bind
  ("<C-m>" . elmacro-show-last-macro))

(use-package multiple-cursors
  :ensure t
  :bind
  ("C-n" . mc/mark-next-like-this)
  ("C-p" . mc/mark-previous-like-this))

(use-package org
  :ensure t)

(use-package tex
  :ensure auctex
  :defer 10)

(use-package cdlatex
  :ensure t
  :hook ((LaTeX-mode latex-mode) . cdlatex-mode))

;; ;; (use-package poly-org
;; ;;   :hook (org-mode . poly-org-mode))

(use-package highlight-parentheses
  :ensure t
  :diminish
  :hook ((rainbow-delimiters-mode) . highlight-parentheses-mode))

;; (global-set-key (kbd "H-a H-a H-a") 'outline-show-all)

(use-package org-ref
  :ensure t
  :bind
  (:map org-mode-map
   ("s-]" . org-ref-helm-insert-ref-link)
   ("s-[" . org-ref-helm-insert-label-link)))

(use-package helm
  :ensure t
  :diminish
  :bind
  ("M-x" . helm-M-x)
  ("C-x C-f" . helm-find-files)
  ("C-x b" . helm-buffers-list)
  :config (helm-mode 1))

(add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
(add-to-list 'default-frame-alist '(ns-appearance . dark))

(defun my:before-space ()
  "See if there is whitespace before the point."
  (interactive "P")
  (eq ?\s (char-after))
  )

(defun my:before-whitespace ()
  "Return t if the point lies before whitespace."
  (interactive "P")
  (string-match-p "^\\s-+" (buffer-substring-no-properties (point) (point-at-eol))))

(defun my:after-whitespace ()
  "Return non-nil if we're after whitespace."
  (interactive "P")
  (string-match-p "\\s-+$" (buffer-substring-no-properties (point-at-bol) (point))))

(defun my:at-indentation ()
  "Return t if at indentation."
  (interactive "P")
  (string-match-p "^\\s-+$" (buffer-substring-no-properties (point-at-bol) (point))))

(defun my:interword ()
  "Return t if inside a word."
  (interactive "P")
  )


(use-package aggressive-indent
  :ensure t)


(add-to-list 'mykie:normal-conditions
			 '(:before-space . (my:before-space)))

(add-to-list 'mykie:normal-conditions
			 '(:before-whitespace . (my:before-whitespace)))

(add-to-list 'mykie:normal-conditions
			 '(:after-whitespace . (my:after-whitespace)))
(add-to-list 'mykie:normal-conditions
			 '(:at-indentation . (my:at-indentation)))

(add-to-list 'mykie:normal-conditions
			 '(:interword . (and
							 (not (my:before-whitespace))
							 (not (my:after-whitespace)))))
(add-to-list 'mykie:normal-conditions
			 '(:word-begin . (and
							 (not (my:before-whitespace))
							 (my:after-whitespace))))

(add-to-list 'mykie:normal-conditions
			 '(word-end . (and
							  (my:before-whitespace)
							  (not (my:after-whitespace)))))

(add-to-list 'mykie:normal-conditions
			 '(:in-quotes . (er--point-inside-string-p)))


(global-set-key (kbd "C-x w") 'kill-this-buffer)
(global-set-key (kbd "s-a") 'er/expand-region)
(global-set-key (kbd "C-j") 'join-line)
(global-unset-key (kbd "s-k"))

;; Mykie stuff
(mykie:set-keys nil
  "C-a"
  :default (back-to-indentation)
  :bolp left-char
  :at-indentation beginning-of-line
  "<H-backspace>"
  :default delete-char
  :region delete-region
  :prog sp-delete-char
  :region&prog sp-delete-region
  "s-c"
  :region kill-ring-save
  :at-indentation (lambda ()
					(interactive)
					(move-beginning-of-line 1)
					(kill-line)
					(yank))
  :eolp (progn (kill-whole-line)(yank))
  :default helm-show-kill-ring
  "s-v"
  :default yank
  :at-indentation (lambda ()
					(progn (let ((beg (point)))
							   (yank)
							   (indent-region beg (point)))))
  :region (lambda ()
			(progn (call-interactively 'delete-region)
				   (yank)))
  "s-k s-l"
  :default local-set-key
  "<s-backspace>"
  :default kill-whole-line
  :eolp kill-whole-line
  :interword kill-line
  :region kill-region
  "s-s"
  :default save-buffer
  :read-only sudo-save
  "C-e"
  :default end-of-visual-line
  :eolp right-char
  :bolp (if (my:before-whitespace) (forward-to-indentation 0) (end-of-visual-line))
  :repeat end-of-line
  "s-9"
  :default (insert "(")
  :in-quotes (insert "(")
  :eolp (insert "()")
  :at-indentation (save-excursion (insert "(") (end-of-line) (insert ")"))
  :word-begin (save-excursion (insert "(") (sp-forward-sexp) (insert ")"))
  :interword (save-excursion (insert "(") (sp-forward-sexp) (insert ")"))
  "s-0"
  :default (insert ")")
  :in-quotes (insert ")")
  :eolp (save-excursion (insert ")") (back-to-indentation) (insert "("))
  :word-end (save-excursion (insert ")") (sp-backward-sexp) (insert "("))
  :interword (save-excursion (forward-word) (insert ")") (left-char) (sp-backward-sexp 2) (insert "("))
  "s-["
  :default (insert "[")
  :in-quotes (insert "[")
  :eolp (progn (insert "[") (save-excursion (insert "]")))
  :at-indentation (save-excursion (insert "[") (end-of-line) (insert "]"))
  :word-begin (save-excursion (insert "[") (sp-forward-sexp) (insert "]"))
  :interword (save-excursion (insert "[") (sp-forward-sexp) (insert "]"))
  "s-]"
  :default (insert "]")
  :in-quotes (insert "]")
  :eolp (save-excursion (insert "]") (back-to-indentation) (insert "["))
  :word-end (save-excursion (insert "]") (sp-backward-sexp) (insert "["))
  :interword (save-excursion (forward-word) (insert "]") (left-char) (sp-backward-sexp 2) (insert "["))
  )

(defun increment-number-at-point ()
  (interactive)
  (skip-chars-backward "0-9")
  (or (looking-at "[0-9]+")
      (error "No number at point"))
  (replace-match (number-to-string (1+ (string-to-number (match-string 0))))))

(use-package avy
  :ensure t
  :bind ("C-f SPC" . avy-goto-char)
  ("C-f f" . avy-goto-line)
  ("C-f C-f" . avy-goto-word-0))


(use-package esh-autosuggest
  :hook (eshell-mode . esh-autosuggest-mode)
  :ensure t)

(use-package elpy
  :ensure t)

(use-package elpygen
  :ensure t)

(use-package qml-mode
  :ensure t
  :hook (qml-mode . (aggressive-indent-mode subword-mode hs-minor-mode))
  :bind ("s-{" . bsd-style-braces))

(use-package company-qml
  :ensure t)


;; This UNFUCKS the default behaviour of inserting a ~(\ref{eq:}) and
;; asking you ten questions.  Since the developers of the reftex
;; package can't be bothered, I'll add this myself.
(setq reftex-label-alist '((nil ?e nil "~\\eqref{%s}" nil nil)))
(setq reftex-plug-into-AUCTeX t)
(add-hook 'LaTeX-mode-hook
		  '(lambda ()
			 (progn
			   (TeX-add-symbols '("eqref" TeX-arg-ref (ignore)))
			   (setq TeX-electric-math t)
			   )))

(global-set-key (kbd "<C-wheel-down>") 'nil)
(global-set-key (kbd "<C-wheel-up>") 'nil)
(global-unset-key (kbd "M-w"))
(global-set-key (kbd "M-w w") 'kill-ring-save)
(global-set-key (kbd "M-w q") 'kill-region)
(global-set-key (kbd "M-w e") 'yank)

(provide 'init)
(setq gc-cons-threshold 1000000))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(TeX-view-program-selection
   '(((output-dvi has-no-display-manager)
	  "dvi2tty")
	 ((output-dvi style-pstricks)
	  "dvips and gv")
	 (output-dvi "xdvi")
	 (output-pdf "Okular")
	 (output-html "xdg-open")))
 '(cdlatex-paired-parens "")
 '(cdlatex-use-dollar-to-ensure-math nil)
 '(company-auto-commit-chars 'ignore)
 '(company-echo-delay 1 t)
 '(company-frontends
   '(company-echo-strip-common-frontend company-echo-metadata-frontend company-preview-if-just-one-frontend))
 '(company-idle-delay 0.3)
 '(company-minimum-prefix-length 2)
 '(company-quickhelp-mode t)
 '(company-search-regexp-function 'company-search-flex-regexp)
 '(company-selection-wrap-around t)
 '(company-show-numbers t)
 '(company-tabnine-always-trigger nil)
 '(company-transformers
   '(company-sort-by-occurrence company-sort-by-backend-importance))
 '(font-latex-math-environments '("align"))
 '(helm-boring-buffer-regexp-list '("\\` " "\\`\\*helm" "\\`\\*Echo Area" "\\`\\*Minibuf"))
 '(indicate-empty-lines t)
 '(inhibit-default-init t)
 '(inhibit-startup-buffer-menu t)
 '(inhibit-startup-echo-area-message "app")
 '(inhibit-startup-screen t)
 '(lsp-ui-doc-enable nil)
 '(lsp-ui-doc-position 'bottom)
 '(lsp-ui-doc-use-webkit t)
 '(mac-command-modifier 'super)
 '(mac-option-modifier 'meta)
 '(org-agenda-files
   '("~/Yandex.Disk.localized/org-notes/research-proposals.org"))
 '(org-highlight-latex-and-related '(native latex script entities))
 '(org-latex-classes
   '(("article" "\\documentclass[11pt]{article}"
	  ("\\section{%s}" . "\\section*{%s}")
	  ("\\subsection{%s}" . "\\subsection*{%s}")
	  ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
	  ("\\paragraph{%s}" . "\\paragraph*{%s}")
	  ("\\subparagraph{%s}" . "\\subparagraph*{%s}"))
	 ("report" "\\documentclass[11pt]{report}"
	  ("\\part{%s}" . "\\part*{%s}")
	  ("\\chapter{%s}" . "\\chapter*{%s}")
	  ("\\section{%s}" . "\\section*{%s}")
	  ("\\subsection{%s}" . "\\subsection*{%s}")
	  ("\\subsubsection{%s}" . "\\subsubsection*{%s}"))
	 ("book" "\\documentclass[11pt]{book}"
	  ("\\part{%s}" . "\\part*{%s}")
	  ("\\chapter{%s}" . "\\chapter*{%s}")
	  ("\\section{%s}" . "\\section*{%s}")
	  ("\\subsection{%s}" . "\\subsection*{%s}")
	  ("\\subsubsection{%s}" . "\\subsubsection*{%s}"))
	 ("mnras" "\\documentclass[usenatbib]{mnras}"
	  ("\\section{%s}" . "\\section*{%s}")
	  ("\\subsection{%s}" . "\\subsection*{%s}")
	  ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
	  ("\\paragraph{%s}" . "\\paragraph*{%s}")
	  ("\\subparagraph{%s}" . "\\subparagraph*{%s}"))))
 '(org-latex-default-packages-alist
   '(("AUTO" "inputenc" t
	  ("pdflatex"))
	 ("english" "babel" t
	  ("pdflatex"))
	 ("" "hyperref" nil nil)
	 ("" "ulem" nil nil)
	 ("" "grffile" nil nil)
	 ("" "longtable" nil nil)
	 ("" "capt-of" nil nil)))
 '(org-src-fontify-natively t)
 '(package-selected-packages
   '(evil lsp-jedi helm-company company-helm esh-autosuggest edit-indirect drag-stuff zoom yasnippet-snippets yaml-mode which-key use-package-ensure-system-package use-package-chords smartparens rainbow-delimiters org-ref mykie multiple-cursors magit lsp-ui highlight-parentheses flycheck expand-region esup elpygen elpy elmacro editorconfig doom-themes doom-modeline diminish company-tabnine company-quickhelp company-qml company-lsp cdlatex ccls avy auctex aggressive-indent))
 '(tool-bar-mode nil)
 '(yas-global-mode 1)
 '(yas-use-menu 'abbreviate)
 '(yas-verbosity 3 t)
 '(yas-wrap-around-region t))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "IBM Plex Mono" :foundry "IBM ")))))
(provide 'init)
;;; init.el ends here
