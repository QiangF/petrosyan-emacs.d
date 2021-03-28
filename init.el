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


(package-initialize)


(setq make-backup-files nil)
(global-auto-composition-mode t)
(tool-bar-mode -1)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(setenv "PATH"
		"/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/Library/Apple/usr/bin:/Library/TeX/texbin")

(setq kill-buffer-query-functions
	  (delq 'process-kill-buffer-query-function
			kill-buffer-query-functions))


(global-set-key (kbd "<C-wheel-down>") 'nil)
(global-set-key (kbd "<C-wheel-up>") 'nil)

;; Yank commands.
(global-unset-key (kbd "M-w"))
(global-set-key (kbd "M-w w") 'kill-ring-save)
(global-set-key (kbd "M-w q") 'kill-region)
(global-set-key (kbd "M-w e") 'yank)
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

(use-package rust-mode
  :ensure t)

(use-package rustic
  :ensure t
  :bind (:map rustic-mode-map
              ("M-j" . lsp-ui-imenu)
              ("M-?" . lsp-find-references)
              ("C-c C-c l" . flycheck-list-errors)
              ("C-c C-c a" . lsp-execute-code-action)
              ("C-c C-c r" . lsp-rename)
              ("C-c C-c q" . lsp-workspace-restart)
              ("C-c C-c Q" . lsp-workspace-shutdown)
              ("C-c C-c s" . lsp-rust-analyzer-status))
  :config
  (setq rustic-format-on-save t))



(use-package flyspell
  :ensure t
  :hook ((markdown-mode text-mode LaTeX-mode) . (lambda () (flyspell-mode 1)))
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


;; (use-package doom-themes
;;   :ensure t
;;   :config
;;   ;; Global settings (defaults)
;;   (setq doom-themes-enable-bold t
;; 		doom-themes-enable-italic t)
;;   (load-theme 'doom-acario-dark t)
;;   (doom-themes-visual-bell-config)
;; 	(doom-themes-neotree-config)
;;   (doom-themes-org-config))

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


(defun sudo-save ()
  "Save the BUFFER with sudo permissions."
  (interactive)
  (if (not buffer-file-name)
	  (write-file (concat "/sudo:root@localhost:"
						  (ido-read-file-name "File:")))
	(write-file (concat "/sudo:root@localhost:"
						buffer-file-name))))

(message "past sudo-save")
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
  :hook
  ((prog-mode LaTeX-mode org-mode) . rainbow-delimiters-mode))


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
  :ensure t)

(use-package tex
  :ensure auctex
  :defer 10)

(use-package cdlatex
  :ensure t
  :bind
  (:map cdlatex-mode-map
		("(" . sp-wrap-round)
		("[" . sp-wrap-square)
		("{" . sp-wrap-curly)
		("s-]" . org-ref-helm-insert-ref-link)
		("s-[" . org-ref-helm-insert-label-link))))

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
  :hook (qml-mode . (yas-activate-extra-mode 'qml-mode)) ; Either yas or qml-mode are misbehaving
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



(provide 'init)
(setq gc-cons-threshold 1000000)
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
<<<<<<< HEAD
 '(ansi-color-names-vector
   ["#ffffff" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e"])
=======
>>>>>>> origin/master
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
 '(custom-enabled-themes '(app-monochrome-light))
 '(custom-safe-themes
   '("59ca0f1b4295419e598aa0caa44b8d6f2e2167b43a210844056eab639564c19c" "d9d291fe8fb9b4e097b4f06dccc4e2720b6b368e30b89fc05f1ff22cae53a8aa" "fd62a657e66dd0c4b05c4bce1da7336ef680d62ef32cd990b39aca651c74ee10" "e1cfc4f76ff6d01b0a8980df48f9be90d7e7be775211c64b05fe0dffb24613b3" "480fa1270cd9b29b19aed191d9244cf7738ed79ef43d8db725c76e880c623072" "fc8f8e5d0daf0f68c8b8b9dbe3bb858dbd344ec4de56bb2c1aa276993825844d" "cc884f975da4da8677ea5ee4fd27771bd9f81b5dce056572a2572028e3705eaa" "24165e913e9668e59ce9028a2113209de8051e6bd10c36998809e13cd9839e54" "c5214221b9b606048208bba6e9d508c86def32227ba661afcca97586c6c28a89" "d0de77b21564db8f2240825fc32a7ed02492212a8863e6742754c845677c9fd4" "ecf874130873c97c3d09b77264f551ddc6fa248e7bab679616b86c3ab283c515" "e4a8f305cdc6381957f7bf60746ff0be5af2f59771f499dba37a35ea278c3949" "f116d77095229ab78d060378611334947dcdb56b46b0a8804dff7ff0ad6607aa" "bf40357e691f1de877fa7913234acfa674ad240e57c59eb1dfa275cccc844652" "37d6575c29832658d139f93219b980f3384182ee1c09dc001af9ade9f1d71fad" "59ce5ffc63d0ed3f2a985bab713415c3eea1b8e8cd8085dc1aa726a4d2e69a10" "6c03c5e1185bb364a6e0c8605d3bb89e3f2f37b49a9c17ae7e55e9983eef76b9" "e386879bb1d749532b77d7b62f8c7c1128d585266b794135ae38c168738573a9" "6ddb53714f6166e051a00dd13b0a24b2bc4910313dd5bac0e39aeeea6c063750" "f3e8fdaff1b93f851d75f3238a7721ce32603f8e1b54ccd42aae4fe54209264b" "89a2f1804a6cc6c5dfe9616a574ed817bda6da5c01a29cbef948b6be33a38f63" "66016a07ce945e812c984a62c6629076a650f88b6c45cb7fe9c1853056010003" "e30a318417961a207f6f9e20fe84974f4d0aba7721d93768ad1a2ac25a4fd853" "c174940ccc3d6a5326ec2452031b950c54296bfa3c634c67b97a307d2a4fe6d1" "a81467a193244de110fa73bfb5dc313cb8a1e089cf97241bf1182c369c312e8f" "9f59d012e61f7b6783545343dbbdf141ccd7d0739e004422c162030ac085dfa6" "58448e2c31653d7ddb2ffbd4e85d91c6e8da26becd9a935b77fa264a6e661d69" "54cf3f8314ce89c4d7e20ae52f7ff0739efb458f4326a2ca075bf34bc0b4f499" "587938eeeaefd2b2f68a0970e02985246a28c02c1c140cb0943d2b6909c47261" "7d708f0168f54b90fc91692811263c995bebb9f68b8b7525d0e2200da9bc903c" "c83c095dd01cde64b631fb0fe5980587deec3834dc55144a6e78ff91ebc80b19" "730a87ed3dc2bf318f3ea3626ce21fb054cd3a1471dcd59c81a4071df02cb601" "2cdc13ef8c76a22daa0f46370011f54e79bae00d5736340a5ddfe656a767fddf" "93ed23c504b202cf96ee591138b0012c295338f38046a1f3c14522d4a64d7308" "2f1518e906a8b60fac943d02ad415f1d8b3933a5a7f75e307e6e9a26ef5bf570" "9efb2d10bfb38fe7cd4586afb3e644d082cbcdb7435f3d1e8dd9413cbe5e61fc" "cae81b048b8bccb7308cdcb4a91e085b3c959401e74a0f125e7c5b173b916bf9" "01cf34eca93938925143f402c2e6141f03abb341f27d1c2dba3d50af9357ce70" "5036346b7b232c57f76e8fb72a9c0558174f87760113546d3a9838130f1cdb74" "74ba9ed7161a26bfe04580279b8cad163c00b802f54c574bfa5d924b99daa4b9" "4a8d4375d90a7051115db94ed40e9abb2c0766e80e228ecad60e06b3b397acab" "37a4701758378c93159ad6c7aceb19fd6fb523e044efe47f2116bc7398ce20c9" "3df5335c36b40e417fec0392532c1b82b79114a05d5ade62cfe3de63a59bc5c6" "188fed85e53a774ae62e09ec95d58bb8f54932b3fd77223101d036e3564f9206" "e6ff132edb1bfa0645e2ba032c44ce94a3bd3c15e3929cdf6c049802cf059a2a" "76bfa9318742342233d8b0b42e824130b3a50dcc732866ff8e47366aed69de11" "c4bdbbd52c8e07112d1bfd00fee22bf0f25e727e95623ecb20c4fa098b74c1bd" "a3b6a3708c6692674196266aad1cb19188a6da7b4f961e1369a68f06577afa16" "f2927d7d87e8207fa9a0a003c0f222d45c948845de162c885bf6ad2a255babfd" "4bca89c1004e24981c840d3a32755bf859a6910c65b829d9441814000cf6c3d0" "990e24b406787568c592db2b853aa65ecc2dcd08146c0d22293259d400174e37" default))
 '(fci-rule-color "#c5c8c6")
 '(font-latex-math-environments '("align"))
 '(helm-boring-buffer-regexp-list '("\\` " "\\`\\*helm" "\\`\\*Echo Area" "\\`\\*Minibuf"))
 '(indicate-empty-lines t)
 '(inhibit-default-init t)
 '(inhibit-startup-buffer-menu t)
 '(inhibit-startup-echo-area-message "app")
 '(inhibit-startup-screen t)
 '(jdee-db-active-breakpoint-face-colors (cons "#969896" "#444444"))
 '(jdee-db-requested-breakpoint-face-colors (cons "#969896" "#282a2e"))
 '(jdee-db-spec-breakpoint-face-colors (cons "#969896" "#282a2e"))
 '(lsp-ui-doc-enable nil)
 '(lsp-ui-doc-position 'bottom)
 '(lsp-ui-doc-use-webkit t)
 '(mac-command-modifier 'super)
 '(mac-option-modifier 'meta)
 '(objed-cursor-color "#282a2e")
 '(org-agenda-files nil)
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
<<<<<<< HEAD
   '(dap-mode rustic rust-mode projectile lsp-python-ms gcmh evil evil-mode lsp-jedi helm-company company-helm esh-autosuggest edit-indirect drag-stuff zoom yasnippet-snippets yaml-mode which-key use-package-ensure-system-package use-package-chords smartparens rainbow-delimiters org-ref mykie multiple-cursors magit lsp-ui highlight-parentheses flycheck expand-region esup elpygen elpy elmacro editorconfig doom-themes doom-modeline diminish company-tabnine company-quickhelp company-qml company-lsp cdlatex ccls avy auctex aggressive-indent))
 '(pdf-view-midnight-colors (cons "#282a2e" "#ffffff"))
 '(rustic-ansi-faces
   ["#ffffff" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e" "#282a2e"])
=======
   '(evil lsp-jedi helm-company company-helm esh-autosuggest edit-indirect drag-stuff zoom yasnippet-snippets yaml-mode which-key use-package-ensure-system-package use-package-chords smartparens rainbow-delimiters org-ref mykie multiple-cursors magit lsp-ui highlight-parentheses flycheck expand-region esup elpygen elpy elmacro editorconfig doom-themes doom-modeline diminish company-tabnine company-quickhelp company-qml company-lsp cdlatex ccls avy auctex aggressive-indent))
>>>>>>> origin/master
 '(tool-bar-mode nil)
 '(vc-annotate-background "#ffffff")
 '(vc-annotate-color-map
   (list
	(cons 20 "#282a2e")
	(cons 40 "#282a2e")
	(cons 60 "#282a2e")
	(cons 80 "#282a2e")
	(cons 100 "#282a2e")
	(cons 120 "#282a2e")
	(cons 140 "#282a2e")
	(cons 160 "#282a2e")
	(cons 180 "#282a2e")
	(cons 200 "#282a2e")
	(cons 220 "#282a2e")
	(cons 240 "#282a2e")
	(cons 260 "#282a2e")
	(cons 280 "#282a2e")
	(cons 300 "#282a2e")
	(cons 320 "#282a2e")
	(cons 340 "#c5c8c6")
	(cons 360 "#c5c8c6")))
 '(vc-annotate-very-old-color nil)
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
