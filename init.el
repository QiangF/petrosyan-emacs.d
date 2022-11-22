;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:

(setq default-frame-alist '((font . "fira code 12")))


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
 '(company-show-quick-access t nil nil "Customized with use-package company-tabnine")
 '(company-tabnine-context-radius 7500)
 '(company-tabnine-context-radius-after 3000)
 '(company-tabnine-max-restart-count 3)
 '(company-tabnine-no-continue nil)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("47810ce141ad18f6a022f47f77e0993e17befdc40b6a46a0808b48d14e235663" "585e2f92a542a52960e9b73929a1bd37e634455de4015d2fdbbe70c2f5cb88af" "adae1b5bd8e413155eca74b5edd53d61baf057aab5754d4a18fb95a8f07cf134" "1c3efbd072fbd2c07917dbd907457196a93f260e9c0ac992f843eca92a1d16db" "54b06e29483f3d254d78a6b4e51cb1aa3d2660ce51df3f93731fc65180698048" "98c3fbabcdb848fd09d12648ff8c5abdd2934ab46fd343b062056236b298ce36" "c67c5a7d3ac76a7a1d4c3881c8fea9128938f60485bec53abba82552f3688235" "8ffc22c1d0ec40e57602159fd75c7004d72a73701a6ab9fe9c6c501ee63210e1" "7b0130d1ea91e74328ed1ea808c9e3a8144276bb83248aeda6e543c2737377e8" "17767985c9cd2a0ef88c972d0120a93d63406398c4619193da60333c935d0824" "b4f2a10c978e34b376732f2806b7f33837aee8546ad46d513a915656c7750c28" "748e40a4d8580032d050c0925f814e72289edf86ce7a2996333c2bd327c582f4" "1712563d76b47388ac0caf8cb396b8223f7834be9cf80fe5f00298ebeaab51bb" "0ddb2dd0715065fdeeda519fc1f3de61decaaa4244a3a4bbf35fdb91580a8766" "dac398f9f7c845edb373661df661deb7f55077463f0bd78c0f1936a224419b29" "94f0efd04f2fe8a3949c857f5a9f5135c37b97c060d9138f3bba2d7e4fb25f94" "3f8ef4c229cea223fa7fc2d06b01ef0587eb8bc64315962c3f702585dbaca2d5" "bb12c8ac082a0dafa339941b28d748df0de75bb86bc31e6eb869a24cbe624c5b" "642c7f133b77e8e0269b52290db7c3fd1d8e0f89458a610c3d799c74e296f07c" "fde8374d76a21d48ef681edabd7b41d86ee0f7d83b10141064e614bdb65d9d9d" "f3fb5c6edbe361c1d72502b5c332ad7e3ace01c251fe5e4c5a6d0b993215c3f5" "370b94705f4d6b87da04940050623ec5f6887d188b465ad2e91588a11071295d" "47693ab5138a0eb765e0a3323ed77bb73647a783055121aa942e4d2fc4b99537" "f9561cb29d2b10866dbef323e3482df8275b3648d847d5148f0c52440d738c8a" "c112c16bdc9ff1568f08ce21ee8061976992312f3b8d57b9a1781f841fc97ede" "801aae0a14d78dd9edea6aab6267e22c6f6222a98e7be5c8406e375464250fb9" "a229e51309bf8985d078604b83e18f4174416e7ce532f3621bc41e60bf76a77c" default))
 '(flyspell-issue-message-flag nil)
 '(gcmh-idle-delay 1)
 '(gcmh-mode t)
 '(indent-tabs-mode nil)
 '(lsp-rust-analyzer-macro-expansion-method 'rustic-analyzer-macro-expand)
 '(lsp-rust-analyzer-server-display-inlay-hints t)
 '(lsp-vetur-format-options-use-tabs nil)
 '(magit-section-visibility-indicator '("…" . t))
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(package-selected-packages
   '(diff-hl git-undo magit-todos magit-todo tide undo-tree fancy-compilation swiper ivy qml-mode lsp-mode company yasnippet bind-chord key-chord all-the-icons all-the-icons-ivy all-the-icons-dired ement dap-cpptools dap-mode eshell-toggle smerge cargo-transient 0blayout company-try-hard async all-the-icons-completion alert visual-fill-column visual-fill vterm eshell-syntax-highlighting eshell-git-prompt tree-sitter-langs tree-sitter capf-autosuggest beacon editorconfig magit-libgit kotlin-mode org-superstar paradox logview logview-mode flymake-hadolint json-mode vmd-mode flymd flymd-flyit evil-mode evil coverlay git-grep string-inflection edit-indirect hl-fill-column cargo-mode cargo-el markdown-toc dockerfile-mode docker-mode virtual-auto-fill which-key gcmh zoom yasnippet-snippets yaml-mode use-package-chords syntactic-close smartparens rustic rust-mode rainbow-delimiters origami nix-mode mykie multiple-cursors magit lsp-ui importmagic helm-lsp helm-company fold-dwim flycheck expand-region elpygen elpy elmacro doom-modeline diminish counsel company-tabnine company-quickhelp company-qml comment-dwim-2 cdlatex ccls auctex aggressive-indent))
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(rustic-cargo-bin "cargo")
 '(warning-suppress-log-types '(((tar link))))
 '(warning-suppress-types '((comp))))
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

(setq custom--inhibit-theme-enable nil)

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
(if first-run (alert "Fetching packages. Please wait." :style 'libnotify))

(require 'use-package)

(use-package gcmh
  :ensure t)

(gcmh-mode)

;;; init.el ends here


(add-to-list 'load-path "~/.emacs.d/elisp/")

(require 'personal)
(require 'packages)
(require 'major-modes)
(require 'appearance)
(require 'keybinds)


(provide 'init)
(if first-run (alert "Done"))
