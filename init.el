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
 '(blink-cursor-blinks 3)
 '(blink-cursor-interval 0.3)
 '(cua-normal-cursor-color 'bar)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-themes-light-theme))
 '(custom-safe-themes
   '("632ca9c171bbbe15b310a2cfd2a2e5005ce26530360dca77e2c600e008c34806"
	 "2aa1d824591abcb14d7e6ed285043e82eaeae5e784efd34bda22b27301bf629b"
	 "c7fb1c0e2ebdfb73f0ccee8e536ba1978aa02dac17e2a18fd79e8ed6cbb3dcbf"
	 default))
 '(markdown-enable-highlighting-syntax t)
 '(markdown-unordered-list-item-prefix "  - ")
 '(org-num-face 'org-code)
 '(package-selected-packages
   '(color-theme-buffer-local buffer-name-relative app-monochrome-theme
							  app-monochrome-themes rmsbolt cua-mode
							  evil ellama lsp-treemacs treemacs rustic
							  rustic-mode avy lsp-ui lsp-mode
							  emmet-mode consult-flyspell bind-key
							  eglot eldoc faceup flymake jsonrpc org
							  project soap-client tramp use-package
							  use-package-ensure-system-package
							  verilog-mode package-lint tabby-mode
							  gsettings all-the-icons-dired
							  code-review html-mode edit-indirect
							  yaml-mode which-key vertico-posframe
							  undo-tree smartparens rainbow-mode
							  rainbow-delimiters projectile
							  org-tree-slide org-modern orderless
							  nix-mode markdown-mode marginalia magit
							  kotlin-mode json-mode gcmh expreg
							  embark-consult editorconfig
							  dockerfile-mode diminish diff-hl delight
							  crdt company cdlatex auctex async
							  aggressive-indent))
 '(safe-local-variable-values
   '((jinx-local-words . "Ok Recurse el fn frac impl todo")
	 (jinx-local-words . "Fira Plex gmail")
	 (jinx-local-words . "Fira Plex el gmail")
	 (jinx-local-words
	  . "DEs Difftastic Greybeard Petrosyan barba devs dwim emph")))
 '(show-trailing-whitespace t)
 '(tabby-api-url "\"http://localhost:8080\""))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(highlight ((t (:background "#bcc" :foreground "black"))))
 '(italic ((t (:slant italic :weight normal :family "IBM Plex Sans"))))
 '(lsp-ui-doc-background ((t (:background "grey90"))))
 '(orderless-match-face-0 ((t (:background "#8cc"))))
 '(orderless-match-face-1 ((t (:slant italic :inherit orderless-match-face-0))))
 '(org-level-2 ((t (:inherit markdown-header-face-1))))
 '(org-modern-todo ((t (:inherit org-todo :height 1.0))))
 '(org-table ((t (:foreground "Blue1" :family "VictorMono Nerd Font"))))
 '(org-verbatim ((t (:inherit org-code :weight light))))
 '(rust-unsafe ((t (:weight bold))))
 '(show-paren-match ((t (:inherit default :background "#8cc"))))
 '(trailing-whitespace ((t (:underline "blue")))))

(put 'secrets-mode 'disabled nil)
