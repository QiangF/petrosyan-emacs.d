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

  (add-to-list 'load-path "~/.emacs.d/elisp/")

  (require 'personal)
  (require 'packages)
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
 '(alert-default-style 'libnotify)
 '(auth-source-save-behavior nil)
 '(auto-save-default nil)
 '(auto-save-interval 150)
 '(auto-save-timeout 10)
 '(auto-save-visited-interval 1)
 '(auto-save-visited-mode t)
 '(byte-compile-call-tree-sort 'calls+callers)
 '(company-idle-delay 60)
 '(company-insertion-triggers nil)
 '(company-quickhelp-mode t nil nil "Customized with use-package company-quickhelp")
 '(company-show-quick-access t nil nil "Customized with use-package company-tabnine")
 '(company-tabnine-context-radius 7500)
 '(company-tabnine-context-radius-after 3000)
 '(company-tabnine-max-restart-count 3)
 '(company-tabnine-no-continue nil)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("8ffc22c1d0ec40e57602159fd75c7004d72a73701a6ab9fe9c6c501ee63210e1" "7b0130d1ea91e74328ed1ea808c9e3a8144276bb83248aeda6e543c2737377e8" "17767985c9cd2a0ef88c972d0120a93d63406398c4619193da60333c935d0824" "b4f2a10c978e34b376732f2806b7f33837aee8546ad46d513a915656c7750c28" "748e40a4d8580032d050c0925f814e72289edf86ce7a2996333c2bd327c582f4" "1712563d76b47388ac0caf8cb396b8223f7834be9cf80fe5f00298ebeaab51bb" "0ddb2dd0715065fdeeda519fc1f3de61decaaa4244a3a4bbf35fdb91580a8766" "dac398f9f7c845edb373661df661deb7f55077463f0bd78c0f1936a224419b29" "94f0efd04f2fe8a3949c857f5a9f5135c37b97c060d9138f3bba2d7e4fb25f94" "3f8ef4c229cea223fa7fc2d06b01ef0587eb8bc64315962c3f702585dbaca2d5" "bb12c8ac082a0dafa339941b28d748df0de75bb86bc31e6eb869a24cbe624c5b" "642c7f133b77e8e0269b52290db7c3fd1d8e0f89458a610c3d799c74e296f07c" "fde8374d76a21d48ef681edabd7b41d86ee0f7d83b10141064e614bdb65d9d9d" "f3fb5c6edbe361c1d72502b5c332ad7e3ace01c251fe5e4c5a6d0b993215c3f5" "370b94705f4d6b87da04940050623ec5f6887d188b465ad2e91588a11071295d" "47693ab5138a0eb765e0a3323ed77bb73647a783055121aa942e4d2fc4b99537" "f9561cb29d2b10866dbef323e3482df8275b3648d847d5148f0c52440d738c8a" "c112c16bdc9ff1568f08ce21ee8061976992312f3b8d57b9a1781f841fc97ede" "801aae0a14d78dd9edea6aab6267e22c6f6222a98e7be5c8406e375464250fb9" "a229e51309bf8985d078604b83e18f4174416e7ce532f3621bc41e60bf76a77c" default))
 '(expand-region-smart-cursor t)
 '(flyspell-issue-message-flag nil)
 '(gcmh-idle-delay 1)
 '(gcmh-mode t)
 '(global-tree-sitter-mode t)
 '(indent-tabs-mode nil)
 '(ivy-mode t)
 '(lsp-keymap-prefix "C-c C-l")
 '(lsp-rust-analyzer-macro-expansion-method 'rustic-analyzer-macro-expand)
 '(lsp-rust-analyzer-server-display-inlay-hints t)
 '(lsp-ui-doc-show-with-cursor nil)
 '(lsp-vetur-format-options-use-tabs nil)
 '(magit-section-visibility-indicator '("…" . t))
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(package-selected-packages
   '(all-the-icons-ivy all-the-icons-dired ement dap-cpptools dap-mode eshell-toggle smerge cargo-transient 0blayout company-try-hard async all-the-icons-completion alert visual-fill-column visual-fill vterm eshell-syntax-highlighting eshell-git-prompt tree-sitter-langs tree-sitter capf-autosuggest beacon editorconfig magit-libgit kotlin-mode org-superstar paradox logview logview-mode flymake-hadolint json-mode vmd-mode flymd flymd-flyit evil-mode evil coverlay git-grep string-inflection edit-indirect hl-fill-column cargo-mode cargo-el markdown-toc dockerfile-mode docker-mode virtual-auto-fill which-key gcmh zoom yasnippet-snippets yaml-mode use-package-chords syntactic-close smartparens rustic rust-mode rainbow-delimiters origami nix-mode mykie multiple-cursors magit lsp-ui importmagic helm-lsp helm-company fold-dwim flycheck expand-region elpygen elpy elmacro doom-modeline diminish counsel company-tabnine company-quickhelp company-qml comment-dwim-2 cdlatex ccls auctex aggressive-indent))
 '(paradox-github-token t)
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(rustic-ansi-faces
   ["black" "red3" "red3" "yellow3" "blue2" "magenta3" "cyan3" "white"])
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
 '(ivy-current-match ((t (:extend t :background "#777" :foreground "white"))))
 '(magit-diff-added ((t (:extend t :foreground "#22aa22"))))
 '(magit-diff-their-highlight ((t (:inherit magit-diff-added-highlight))))
 '(rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
 '(rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
 '(rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))
