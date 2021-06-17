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

(setq kill-buffer-query-functions
  (remq 'process-kill-buffer-query-function
		 kill-buffer-query-functions))


(when (boundp 'package-pinned-packages)
  (setq package-pinned-packages
		'((org-plus-contrib . "org"))))

(if (eq system-type 'darwin)
	(progn
	  (customize-set-value 'mac-command-modifier 'super)
	  (customize-set-value 'mac-option-modifier 'meta)))

(package-initialize)


(setq make-backup-files nil)
(global-auto-composition-mode t)
(tool-bar-mode -1)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(setq kill-buffer-query-functions
	  (delq 'process-kill-buffer-query-function
			kill-buffer-query-functions))

(defun sudo-save ()
  (interactive)
  (if (not buffer-file-name)
      (write-file (concat "/sudo:root@localhost:" (ido-read-file-name "File:")))
    (write-file (concat "/sudo:root@localhost:" buffer-file-name))))

(defun sudo-before-save-hook ()
    (unless(file-writable-p buffer-file-name)
	    (sudo-save))))

(add-hook 'before-save-hook 'sudo-before-save-hook)




(global-set-key (kbd "<C-wheel-down>") 'nil)
(global-set-key (kbd "<C-wheel-up>") 'nil)

;; Yank commands.
(global-unset-key (kbd "M-w"))
(global-set-key (kbd "M-w w") 'kill-ring-save)
(global-set-key (kbd "M-w q") 'kill-region)
(global-set-key (kbd "M-w e") 'yank)
(global-set-key (kbd "M-w a") 'mark-whole-buffer)
(global-set-key (kbd "M-w M-1") 'mark-word)
(global-set-key (kbd "M-w M-2") 'sp-mark-sexp)
(global-set-key (kbd "M-w M-3") 'mark-page)
(global-set-key (kbd "M-w M-r")
				(lambda () (interactive) (erase-buffer) (yank)))


;; Search commands.
(global-unset-key (kbd "C-s"))
(global-set-key (kbd "C-s C-s") 'isearch-forward)
(global-set-key (kbd "C-s r") 'isearch-forward-regexp)
(global-set-key (kbd "C-s C-r") 'replace-string)
(bind-key "C-z" 'repeat)

;; I don't like having two keys do the same thing, especially because
;; I sometimes really want for things to indent and not do the moronic
;; function that you bound in your package.
(define-key input-decode-map "\C-i" [C-i])
(define-key input-decode-map "\C-m" [C-m])
(define-key input-decode-map "\C-[" [C-\[])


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

(use-package rust-mode
  :ensure t)

(use-package rustic
  :ensure t
  :bind
  (:map rustic-mode-map
		("M-j" . lsp-ui-imenu)
		("M-?" . lsp-find-references)
		("C-c C-c l" . flycheck-list-errors)
		("C-c C-c a" . lsp-execute-code-action)
		("C-c C-c r" . lsp-rename)
		("C-c C-c q" . lsp-workspace-restart)
		("C-c C-c Q" . lsp-workspace-shutdown)
		("C-c C-c s" . lsp-rust-analyzer-status))
  :custom
  (rustic-format-on-save t))



(use-package flyspell
  :ensure t
  :hook
  ((markdown-mode text-mode LaTeX-mode)
   . (lambda () (flyspell-mode 1)))
  :init
  (progn
	(setq-default ispell-program-name "aspell")
	(setq-default ispell-dictionary "english")))

;; ;; ;; todo split off into a different file.

(use-package yasnippet
  :ensure t
  :diminish yas-global-mode
  :mode ("/\\.emacs\\.d/snippets/" . snippet-mode)
  :init
  (yas-global-mode)
  :custom
  (yas-verbosity 3)
  (yas-wrap-around-region t)
  (yas-use-menu 'abbreviate))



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
  :custom
  (company-idle-delay 3)
  (company-show-numbers t)
  (company-echo-delay 2)
  (company-minimum-prefix-length 3)
  (company-selection-wrap-around t)
  (company-show-numbers t)
  (company-transformers
   '(company-sort-by-occurrence company-sort-by-backend-importance)))

(use-package helm-company
  :ensure t)

(eval-after-load 'company
  '(progn
	 (define-key company-mode-map (kbd "C-SPC") 'helm-company)
	 (define-key company-active-map (kbd "C-SPC") 'helm-company)))

(use-package company-tabnine
  :ensure t
  :config
  (defun tabnine () (interactive)
		 (add-to-list 'company-backends #'company-tabnine)
		 (message "tabnine enabled")))


(use-package yaml-mode
  :ensure t
  :defer 10
  :hook (yaml-mode . whitespace-mode))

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


;; (use-package company-lsp
;;   :ensure t
;;   :config (push 'company-lsp company-backends))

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
	(sp-local-pair "/" "/"
				   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
	(sp-local-pair "~" "~"
				   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
	(sp-local-pair "=" "="
				   :unless '(sp-point-after-word-p sp--org-inside-LaTeX))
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


(message "past drag-stuff")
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

(use-package lsp-mode
  :ensure t
  :hook
  (sh-mode . lsp)
  (python-mode . lsp)
  (c++-mode . lsp)
  (rust-mode . lsp)
  :custom
  (lsp-rust-analyzer-cargo-watch-command "clippy")
  (lsp-eldoc-render-all t)
  (lsp-idle-delay 1.2)
  (lsp-rust-analyzer-server-display-inlay-hints t))

(use-package dap-mode
  :ensure t)

(use-package lsp-ui
  :ensure t
  :config
  :custom
  (lsp-ui-doc-enable nil))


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
  :hook
  ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode))
(message "past rainbow delimiters")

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


;; ;; We live in the 21-st century.
;; (define-key function-key-map [tab] nil)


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
  :ensure t
  :hook
  (add-hook 'org-mode-hook 'visual-line-mode))

(use-package tex
  :ensure auctex
  :defer 10
  :config
  (setq reftex-label-alist '((nil ?e nil "~\\eqref{%s}" nil nil)))
  (setq reftex-plug-into-AUCTeX t)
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
  :hook (LaTeX-mode
		 . (lambda ()
			 (progn
			   (TeX-add-symbols '("eqref" TeX-arg-ref (ignore)))
			   (setq TeX-electric-math t))))
  :bind ("s-u" . undollar))

(use-package cdlatex
  :ensure t
  :bind
  :custom
  (cdlatex-paired-parens "")
  (cdlatex-use-dollar-to-ensure-math nil)
  (:map cdlatex-mode-map
		("(" . LaTeX-insert-left-brace)
		("[" . LaTeX-insert-left-brace)
		("{" . LaTeX-insert-left-brace)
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
(global-set-key (kbd "C-x s") 'auto-save-visited-mode)
(global-set-key (kbd "C-x M-q") 'auto-fill-mode)
(global-set-key (kbd "C-x <C-tab>") 'aggressive-indent-mode)
(global-set-key (kbd "s-a") 'er/expand-region)
(global-set-key (kbd "s-q") 'save-buffers-kill-terminal)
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
  :bolp (if (my:before-whitespace)
			(forward-to-indentation 0) (end-of-visual-line))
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
  :interword (save-excursion
			   (forward-word) (insert ")")
			   (left-char) (sp-backward-sexp 2) (insert "("))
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
  :interword (save-excursion
			   (forward-word) (insert "]")
			   (left-char) (sp-backward-sexp 2) (insert "["))
  )
(message "past MyKie")

(defun increment-number-at-point ()
  "Increment the number at point."
  (interactive)
  (skip-chars-backward "0-9")
  (or (looking-at "[0-9]+")
	  (error "No number at point"))
  (replace-match
   (number-to-string
	(1+
	 (string-to-number (match-string 0))))))

(use-package avy
  :ensure t
  :init (global-unset-key (kbd "C-f"))
  :bind ("C-f SPC" . avy-goto-char)
  ("C-f f" . avy-goto-line)
  ("C-f C-f" . avy-goto-word-0))

(use-package evil
  :ensure t
  :bind ("ESC ESC RET" . evil-mode))

(use-package esh-autosuggest
  :hook (eshell-mode . esh-autosuggest-mode)
  :ensure t)

(use-package elpy
  :ensure t)

(use-package projectile
  :ensure t)

(use-package elpygen
  :ensure t)

(use-package gcmh
  :ensure t
  :init (gcmh-mode 1)
  )

(use-package qml-mode
  :ensure t
  :hook (qml-mode . (yas-activate-extra-mode 'qml-mode))
  :bind ("s-{" . bsd-style-braces))

(use-package nix-mode
  :ensure t)

(use-package company-qml
  :ensure t)




(setq gc-cons-threshold 1000000)
(provide 'init)
;;; init.el ends here
