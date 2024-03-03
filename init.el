;;; init --- Initialisation file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialisation for Emacs

;;; Code:

(setq read-process-output-max (* 1024 1024))

(defvar first-run nil)
(defun notify-send (message)
  "Send a desktop notification with the given MESSAGE."
  (interactive (list (read-string "Message: ")))
  (let ((cmd (concat "notify-send "
					 "'" message "'"
					 " -i emacs"
					 " -a Emacs"
					 " -t 5000")))
	(when first-run (shell-command cmd))))

(require 'package)
;; Any add to list for package-archives (to add marmalade or melpa) goes here
(add-to-list 'package-archives
	'("MELPA" .
	  "http://melpa.org/packages/"))
(package-initialize)

(notify-send "Installing essential packages")

(use-package delight
  :ensure t)

(use-package gcmh
  :ensure t
  :delight
  :config (gcmh-mode)
  :custom
  (gcmh-idle-delay 1))

(use-package autorevert
  :delight auto-revert-mode)

(add-to-list 'load-path (concat user-emacs-directory "elisp/"))

(require 'personal)
(require 'packages)
(require 'major-modes)
(require 'appearance)
(require 'snippets)
(require 'keybinds)

(provide 'init)
;;; init.el ends here


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auth-sources '(default))
 '(custom-enabled-themes '(app-monochrome-dark))
 '(markdown-enable-highlighting-syntax t)
 '(markdown-unordered-list-item-prefix "  - ")
 '(package-selected-packages
   '(evil ellama lsp-treemacs treemacs rustic rustic-mode avy lsp-ui lsp-mode emmet-mode consult-flyspell bind-key eglot eldoc faceup flymake jsonrpc org project soap-client tramp use-package use-package-ensure-system-package verilog-mode package-lint tabby-mode gsettings all-the-icons-dired code-review html-mode edit-indirect yaml-mode which-key vertico-posframe undo-tree smartparens rainbow-mode rainbow-delimiters projectile org-tree-slide org-modern orderless nix-mode markdown-mode marginalia magit kotlin-mode json-mode gcmh expreg embark-consult editorconfig dockerfile-mode diminish diff-hl delight crdt company cdlatex auctex async aggressive-indent))
 '(safe-local-variable-values
   '((jinx-local-words . "Fira Plex el gmail")
	 (jinx-local-words . "DEs Difftastic Greybeard Petrosyan barba devs dwim emph")))
 '(show-trailing-whitespace t)
 '(tabby-api-url "\"http://localhost:8080\""))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(fancy-compilation-default-face ((t (:inherit default))))
 '(trailing-whitespace ((t (:underline "blue")))))

(put 'secrets-mode 'disabled nil)
