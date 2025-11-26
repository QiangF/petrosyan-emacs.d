;;; keybindings --- my personal key binds.  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:

;; Less insane defaults:
(require 'personal)
(require 'packages)

;; Bringing emacs into the 21-st century
(define-key input-decode-map [?\C-i] (kbd "<C-i>"))
(define-key input-decode-map [?\C-m] (kbd "<C-m>"))
(define-key input-decode-map [?\C-\[] (kbd "<C-[>"))

(define-key emacs-lisp-mode-map (kbd "M-RET") 'insert-use-package)

;; Window
(global-set-key (kbd "C-a") 'nav-back)
(global-set-key (kbd "C-e") 'nav-forward)
(global-set-key (kbd "C-w") 'select-and-yank-dwim)
(global-set-key (kbd "<end>") 'nav-forward)
(global-set-key (kbd "<home>") 'nav-back)
(global-set-key (kbd "<delete>") 'delete-forward-char-dwim)
(global-set-key (kbd "<backspace>") 'delete-backward-char-dwim)
(global-set-key (kbd "M-<backspace>") 'sp-backward-delete-sexp)
(global-set-key [remap dabbrev-expand] 'hippie-expand)
(global-set-key (kbd "C-d") 'kill-dwim)
(global-set-key (kbd "s-w") 'delete-window)
(global-set-key (kbd "s-S-w") 'delete-other-windows)
(global-set-key (kbd "s-d") 'bookmark-set)
(global-set-key (kbd "M-Q") 'unfill-paragraph)

(provide 'keybinds)
;;; keybinds.el ends here
