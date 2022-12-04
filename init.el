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
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("47810ce141ad18f6a022f47f77e0993e17befdc40b6a46a0808b48d14e235663" default))
 '(flyspell-issue-message-flag nil)
 '(indent-tabs-mode nil)
 '(magit-section-visibility-indicator '("…" . t))
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(smerge-command-prefix (kbd "M-m"))
 '(warning-suppress-log-types '(((tar link))))
 '(warning-suppress-types '((comp))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dired-directory ((t (:box (:line-width (2 . 2) :color "grey75" :style released-button)))))
 '(highlight-indent-guides-character-face ((t (:foreground "light gray"))))
 '(highlight-indent-guides-stack-character-face ((t (:foreground "white"))))
 '(highlight-indent-guides-top-character-face ((t (:foreground "white"))))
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
(if first-run (alert "Done"))
