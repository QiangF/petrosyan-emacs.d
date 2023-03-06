;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:

;; (setq default-frame-alist '((font . "fira code 12")))

;; FIXME: using lambdas in hooks isn't a good idea

;; nested ifs are mostly replaceable with cond

;; why use setq, global-set-key, add-hook, customize-set-value etc
;; when there are already use-package keywords for these?

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auth-source-save-behavior nil)
 '(auto-save-default nil)
 '(auto-save-interval 150)
 '(auto-save-timeout 10)
 '(auto-save-visited-interval 1)
 '(auto-save-visited-mode t)
 '(byte-compile-call-tree-sort 'calls+callers)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("47810ce141ad18f6a022f47f77e0993e17befdc40b6a46a0808b48d14e235663" default))
 '(eldoc-documentation-strategy 'eldoc-documentation-compose-eagerly)
 '(eldoc-echo-area-prefer-doc-buffer t)
 '(eldoc-idle-delay 0.2)
 '(eldoc-minor-mode-string nil)
 '(flyspell-issue-message-flag nil)
 '(indent-tabs-mode nil)
 '(package-selected-packages
   '(swiper ivy all-the-icons qml-mode rust-mode lsp-mode hydra magit flycheck async company yasnippet bind-chord key-chord tree-sitter-langs rust-ts-mode all-the-icons-completion smartparens eshell-syntax-highlighting alert cargo-mode cargo-transient mykie tide company-try-hard gcmh elpygen counsel all-the-icons-dired yasnippet-snippets vmd-mode lsp-ui comment-dwim-2 use-package-chords zoom company-quickhelp kotlin-mode json-mode cdlatex ccls company-qml nix-mode elmacro aggressive-indent fold-dwim string-inflection org-superstar rainbow-mode fancy-compilation hl-fill-column flymake-hadolint doom-modeline expand-region coverlay multiple-cursors tree-sitter which-key diff-hl elpy magit-todos paradox editorconfig drag-stuff git-grep dockerfile-mode visual-fill-column company-tabnine rustic capf-autosuggest eshell-git-prompt yaml-mode highlight-indent-guides rainbow-delimiters undo-tree logview dap-mode diminish beacon auctex use-package-hydra))
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(warning-suppress-log-types '(((tar link))))
 '(warning-suppress-types '((comp))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dired-directory ((t (:box (:line-width (2 . 2) :color "grey75" :style released-button)))))
 '(eglot-highlight-symbol-face ((t (:inherit highlight))))
 '(eldoc-highlight-function-argument ((t (:inherit highlight)))))

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))

(package-initialize)

(defvar first-run nil)

;; Bootstrap `use-package'
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package)
  (setq first-run t))

(use-package alert :ensure t :custom (alert-deafult-style 'libnotify))
(when first-run (alert "Fetching packages. Please wait." :style 'libnotify))

(require 'use-package)

(use-package gcmh
  :ensure t
  :custom
  (gcmh-idle-delay 1))

(gcmh-mode)

;;; init.el ends here


(add-to-list 'load-path "~/.emacs.d/elisp/")

(require 'personal)
(require 'packages)
(require 'major-modes)
(require 'appearance)
(require 'keybinds)


(provide 'init)
(when first-run (alert "Done"))
