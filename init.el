;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

(progn (add-to-list 'load-path "~/Git/emacs/elpa/gcmh-20201116.2251/")
(gcmh-mode 1))

;;; Code:
(let ((file-name-handler-alist nil))
  (require 'package)
  (add-to-list 'package-archives
			   '("melpa" . "http://melpa.org/packages/") t)
  (when (boundp 'package-pinned-packages)
	(setq package-pinned-packages
		  '((org-plus-contrib . "org"))))
  (package-initialize)
  (unless (package-installed-p 'use-package)
	(package-refresh-contents)
	(package-install 'use-package))

  (eval-when-compile
	(require 'use-package))

  (add-to-list 'load-path "~/Git/emacs/elisp/")
  (add-to-list 'load-path "~/.emacs.d/elisp/")

  (require 'personal)
  (require 'packages)
  (require 'language-servers)
  (require 'major-modes)
  (require 'appearance)
  (require 'keybinds))

(provide 'init)
;;; init.el ends here

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auth-source-save-behavior nil)
 '(auto-save-default nil)
 '(auto-save-interval 150)
 '(auto-save-timeout 10)
 '(auto-save-visited-interval 3)
 '(auto-save-visited-mode t)
 '(byte-compile-call-tree-sort 'calls+callers)
 '(company-tabnine-context-radius 7500)
 '(company-tabnine-context-radius-after 3000)
 '(company-tabnine-max-restart-count 3)
 '(company-tabnine-no-continue nil)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-light))
 '(custom-safe-themes
   '("59ca0f1b4295419e598aa0caa44b8d6f2e2167b43a210844056eab639564c19c" default))
 '(expand-region-smart-cursor t)
 '(global-tree-sitter-mode t)
 '(lsp-ui-doc-show-with-cursor nil)
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(package-selected-packages
   '(syntactic-close syntactix-close importmagic fold-dwim origami tabnine abridge-diff lsp-jedi helm-lsp wanderlust mu4e tree-sitter-langs tree-sitter comment-dwim-2 comment-dwim rmsbolt zoom yasnippet-snippets yaml-mode which-key use-package-ensure-system-package use-package-chords smartparens rustic rust-mode rainbow-delimiters projectile nix-mode mykie multiple-cursors magit lsp-ui latex-pretty-symbols helm-tramp helm-company gcmh flycheck expand-region evil esup esh-autosuggest elpygen elpy elmacro drag-stuff doom-modeline diminish dap-mode company-tabnine company-quickhelp company-qml cdlatex ccls auctex aggressive-indent))
 '(prettify-symbols-unprettify-at-point t)
 '(sp-autoinsert-pair nil)
 '(sp-autoskip-closing-pair nil)
 '(sp-wrap-entire-symbol 'globally))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
 '(rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
 '(rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))
