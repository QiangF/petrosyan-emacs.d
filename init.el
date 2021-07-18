;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:
(let ((file-name-handler-alist nil))
  (setq gc-cons-threshold 10000000000)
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

  (load-file "~/Git/emacs/elisp/personal.el")
  (load-file "~/Git/emacs/elisp/packages.el")
  (load-file "/home/app/Git/emacs/elisp/major-modes.el")
  (load-file "~/Git/emacs/elisp/appearance.el")
  (load-file "~/Git/emacs/elisp/keybinds.el")

  (setq gc-cons-threshold 1000000))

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
 '(global-tree-sitter-mode t)
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(package-selected-packages
   '(abridge-diff lsp-jedi helm-lsp wanderlust mu4e tree-sitter-langs tree-sitter comment-dwim-2 comment-dwim rmsbolt zoom yasnippet-snippets yaml-mode which-key use-package-ensure-system-package use-package-chords smartparens rustic rust-mode rainbow-delimiters projectile nix-mode mykie multiple-cursors magit lsp-ui latex-pretty-symbols helm-tramp helm-company gcmh flycheck expand-region evil esup esh-autosuggest elpygen elpy elmacro drag-stuff doom-modeline diminish dap-mode company-tabnine company-quickhelp company-qml cdlatex ccls auctex aggressive-indent)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
