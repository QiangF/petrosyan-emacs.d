
;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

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

  (use-package gcmh
	:ensure t)

  (gcmh-mode)

  (add-to-list 'load-path "~/Git/emacs/elisp/")
  (add-to-list 'load-path "~/.emacs.d/elisp/")

  (require 'personal)
  (require 'packages)
  (require 'language-servers)
  (require 'major-modes)
  (require 'appearance)
  (require 'keybinds))

;; (set-frame-font "fira code 10" nil t)
(setq default-frame-alist '((font . "fira code 10")))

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
 '(auto-save-visited-interval 1)
 '(auto-save-visited-mode t)
 '(byte-compile-call-tree-sort 'calls+callers)
 '(company-tabnine-context-radius 7500)
 '(company-tabnine-context-radius-after 3000)
 '(company-tabnine-max-restart-count 3)
 '(company-tabnine-no-continue nil)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-light))
 '(custom-safe-themes
   '("65557c9487c3dfe8f273c5374958ece4e6ca440dd54aa60dc2c73737ea37226f" "5d1799c0efb7e69a741e75d2ce7991011a8781de5ca03685f598067f5ceb0802" "00cbecc715e7cdf7f8ba05d6638e97f3373b3e2ad8830c3f09b2e7d409f10b83" "21d412f7d8b4909218975ad9aa4f9c264badb43dea882b6acf826c6a886653f1" "59ca0f1b4295419e598aa0caa44b8d6f2e2167b43a210844056eab639564c19c" default))
 '(expand-region-smart-cursor t)
 '(flyspell-issue-message-flag nil)
 '(global-tree-sitter-mode t)
 '(indent-tabs-mode nil)
 '(ivy-mode t)
 '(lsp-ui-doc-show-with-cursor nil)
 '(lsp-vetur-format-options-use-tabs nil)
 '(magit-section-visibility-indicator '("…" . t))
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(package-selected-packages
   '(beacon editorconfig magit-libgit kotlin-mode org-superstar paradox logview logview-mode flymake-hadolint json-mode vmd-mode flymd flymd-flyit evil-mode evil coverlay git-grep string-inflection edit-indirect hl-fill-column cargo-mode cargo-el markdown-toc dockerfile-mode docker-mode virtual-auto-fill which-key gcmh zoom yasnippet-snippets yaml-mode use-package-chords syntactic-close smartparens rustic rust-mode rainbow-delimiters origami nix-mode mykie multiple-cursors magit lsp-ui importmagic helm-lsp helm-company fold-dwim flycheck expand-region elpygen elpy elmacro doom-modeline diminish counsel company-tabnine company-quickhelp company-qml comment-dwim-2 cdlatex ccls auctex aggressive-indent))
 '(paradox-github-token t)
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(rustic-cargo-bin "cargo")
 '(rustic-cargo-check-arguments "--workspace --benches --tests --examples")
 '(rustic-default-test-arguments "--workspace")
 '(rustic-format-on-save nil t)
 '(rustic-lints-arguments "clippy --workspace --benches --tests --all-features")
 '(rustic-list-project-buffers-function 'rustic-project-buffer-list)
 '(sp-autoinsert-pair nil)
 '(sp-autoskip-closing-pair nil)
 '(sp-wrap-entire-symbol 'globally))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dired-directory ((t (:box (:line-width (2 . 2) :color "grey75" :style released-button)))))
 '(flyspell-incorrect ((t (:background "salmon"))))
 '(ivy-current-match ((t (:extend t :background "#777" :foreground "white"))))
 '(magit-diff-added ((t (:extend t :foreground "#22aa22"))))
 '(magit-diff-their-highlight ((t (:inherit magit-diff-added-highlight))))
 '(magit-section-heading-selection ((t (:extend t :weight bold))))
 '(rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
 '(rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
 '(rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))
