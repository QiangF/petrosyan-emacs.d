;;; init --- Initialisation file for Emacs  -*- lexical-binding: t; -*-

;;; Commentary:
;; Emacs Startup File --- initialisation for Emacs

;;; Code:

(setq read-process-output-max (* 1024 1024))

(require 'package)
(add-to-list 'package-archives
			 '("MELPA" .
			   "http://melpa.org/packages/"))
(package-initialize)

(use-package delight
  :ensure t)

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
 '(TeX-view-program-selection
   '(((output-dvi has-no-display-manager) "dvi2tty")
	 ((output-dvi style-pstricks) "dvips and gv") (output-dvi "xdvi")
	 (output-pdf "Okular") (output-html "xdg-open")))
 '(blink-cursor-blinks 3)
 '(blink-cursor-interval 0.3)
 '(c-default-style
   '((c++-mode . "bsd") (java-mode . "java") (awk-mode . "awk")
	 (other . "gnu")))
 '(cua-normal-cursor-color 'bar)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-themes-dark-theme))
 '(custom-safe-themes
   '("13991e3237ea58af0974ddc2edb4811a188762d7f2f831313651fa5d321345e8"
	 "1f57e271671474bcc878681e98424ff6aa56999f26a1b177fc1e14e97a0d232d"
	 "632ca9c171bbbe15b310a2cfd2a2e5005ce26530360dca77e2c600e008c34806"
	 "2aa1d824591abcb14d7e6ed285043e82eaeae5e784efd34bda22b27301bf629b"
	 "c7fb1c0e2ebdfb73f0ccee8e536ba1978aa02dac17e2a18fd79e8ed6cbb3dcbf"
	 default))
 '(marginalia-align 'left)
 '(marginalia-mode t)
 '(markdown-enable-highlighting-syntax t)
 '(markdown-unordered-list-item-prefix "  - ")
 '(olivetti-style 'fancy)
 '(package-selected-packages
   '(aas abridge-diff ace-popup-menu aggressive-indent
		 all-the-icons-completion all-the-icons-dired apheleia
		 app-monochrome-themes async auctex biblio
		 buffer-name-relative bug-hunter cape cargo-mode
		 cargo-transient cdlatex color-identifiers-mode
		 constult-compile-multi consult-company consult-compile-multi
		 consult-eglot consult-todo consult-yasnippet
		 context-transient corfu crdt dap-mode delight diff-hl
		 difftastic diminish dirvish disposable-key docker
		 docker-compose-mode dockerfile-mode dotenv-mode drag-stuff
		 dumb-jump edit-indirect eglot-x electric-operator
		 elisp-autofmt ellama elmacro elpy elpygen embark-consult
		 emmet-mode epkg eshell-git-prompt eshell-syntax-highlighting
		 expreg fancy-compilation flymake-actionlint flymake-hadolint
		 flymake-languagetool flymake-proselint forge gcmh git-grep
		 helpful highlight-defined highlight-indent-guides jinx
		 json-mode key-quiz kind-icon kotlin-mode langtool
		 languagetool logview lsp-mode lsp-treemacs lsp-ui lsp-ui-mode
		 magit-file-icons marginalia mmm-mode multiple-cursors
		 nix-mode olivetti orderless org-elp org-modern package-lint
		 paradox pkgbuild-mode projection-dape projection-multi
		 projection-multi-embark rainbow-delimiters rainbow-mode
		 realgud rmsbolt rust-mode scopeline simple-httpd smartparens
		 solidity-mode string-inflection sublimity syntactic-close
		 tabby-mode tide transient-posframe treemacs undo-tree vertico
		 vertico-posframe vundo web-mode which-key yasnippet-snippets
		 zoom))
 '(package-vc-selected-packages
   '((ultra-scroll :vc-backend Git :url
				   "https://github.com/jdtsmith/ultra-scroll")
	 (highlight-defined :url
						"https://github.com/Fanael/highlight-defined"
						:branch "master")
	 (disposable-key :url
					 "https://github.com/Greybeard-Entertainment/disposable-key.git"
					 :branch "barba")
	 (eglot-x :url "https://github.com/nemethf/eglot-x" :branch "main")))
 '(rust-ts-flymake-command '("cargo" "clippy"))
 '(safe-local-variable-values
   '((jinx-local-words . "Ok Recurse el fn frac impl todo")
	 (jinx-local-words . "Fira Plex gmail")
	 (jinx-local-words . "Fira Plex el gmail")
	 (jinx-local-words
	  . "DEs Difftastic Greybeard Petrosyan barba devs dwim emph")))
 '(show-trailing-whitespace t)
 '(tabby-api-url "\"http://localhost:8080\"")
 '(tool-bar-mode nil)
 '(vertico-mode t nil nil "Customized with use-package vertico")
 '(which-key-allow-imprecise-window-fit t)
 '(which-key-compute-remaps t)
 '(which-key-ellipsis "...")
 '(which-key-idle-delay 2.0)
 '(which-key-mode t)
 '(whitespace-style
   '(face trailing tabs spaces lines lines-tail newline
		  missing-newline-at-eof empty indentation space-after-tab
		  space-before-tab space-mark tab-mark newline-mark))
 '(yas-global-mode t)
 '(yas-snippet-dirs
   '("/home/app/.config/emacs/snippets" yasnippet-snippets-dir
	 "/home/app/.config/emacs/elpa/elpy-20240109.1445/snippets/"))
 '(zoom-minibuffer-preserve-layout nil)
 '(zoom-mode t nil (zoom))
 '(zoom-size '(100 . 24)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "UbuntuMono Nerd Font" :foundry "DAMA" :slant normal :weight regular :height 98 :width normal))))
 '(font-latex-bold-face ((t (:inherit bold))))
 '(font-latex-italic-face ((t (:inherit italic))))
 '(font-latex-math-face ((t (:family "IBM Plex Mono"))))
 '(font-latex-sectioning-5-face ((t (:inherit org-level-5 :weight bold))))
 '(font-latex-string-face ((t (:inherit font-lock-string-face))))
 '(font-latex-underline-face ((t (:inherit underline))))
 '(font-latex-verbatim-face ((t (:inherit fixed-pitch))))
 '(font-latex-warning-face ((t (:inherit warning))))
 '(font-lock-keyword-face ((t (:weight bold :family "Ubuntu Mono"))))
 '(org-table ((t (:foreground "White" :family "VictorMono Nerd Font")))))

(put 'secrets-mode 'disabled nil)
