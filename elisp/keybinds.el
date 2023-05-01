;;; keybindings --- my personal key binds.

;;; Commentary:

;;; Code:

;; Less insane defaults:
(require 'personal)
(require 'packages)

(global-set-key (kbd "<C-wheel-down>") 'nil)
(global-set-key (kbd "<C-wheel-up>") 'nil)
(global-unset-key (kbd "s-k"))
(global-unset-key (kbd "C-w"))
(global-unset-key (kbd "<f3>"))
(global-unset-key (kbd "C-r"))


;; Bringing emacs into the 21-st century
(define-key input-decode-map [?\C-i] (kbd "<C-i>"))
(define-key input-decode-map [?\C-m] (kbd "<C-m>"))
(define-key input-decode-map [?\C-\[] (kbd "<C-[>"))

;; Function keys.
(global-set-key (kbd "<f3> <f3>") 'kmacro-start-macro-or-insert-counter)
(global-set-key (kbd "<f3> <f4>") 'kmacro-end-or-call-macro)
(global-set-key (kbd "<f3> b") 'kmacro-bind-to-key)
(global-set-key (kbd "<f3> e") 'yas-insert-snippet)
(global-set-key (kbd "<f3> d") 'elmacro-show-last-macro)
(global-set-key (kbd "<f3> v") 'yas-visit-snippet-file)
(global-set-key (kbd "<f3> n") 'yas-new-snippet)

;; Text scale
(global-set-key (kbd "C-=") 'text-scale-increase)
(global-set-key (kbd "C--") 'text-scale-decrease)


(global-set-key (kbd "M-q") 'fill-paragraph)
(global-set-key (kbd "C-b") 'switch-to-minibuffer)
(global-set-key (kbd "ESC ESC d") 'bookmark-delete)
(global-set-key (kbd "C-x w") 'kill-this-buffer)
(global-set-key (kbd "C-x s") 'auto-save-visited-mode)
(global-set-key (kbd "C-x ,") 'customize)
(global-set-key (kbd "C-x M-q") 'auto-fill-mode)
(global-set-key (kbd "C-j") 'join-line)
(global-set-key (kbd "C-c w") 'whitespace-cleanup)
(global-set-key (kbd "C-z") 'undo)
(global-set-key (kbd "C-x u") 'undo-tree-mode)

(key-chord-define-global ";;" 'add-semicolon-at-end)
(key-chord-define-global "{}" 'bsd-style-braces) ;TODO: buggy fn.

(global-set-key (kbd "C-x r") 'revert-buffer)
(global-set-key (kbd "C-x C-r") 'auto-revert-mode)
(global-set-key (kbd "C-x C-l") 'lsp)
(global-set-key (kbd "<f5>") 'compile)
(global-set-key (kbd "C-a") 'nav-back)
(global-set-key (kbd "C-e") 'nav-forward)
(global-set-key (kbd "<f2>") 'counsel-M-x)
(global-set-key (kbd "<f1>") 'imenu)
(global-set-key (kbd "C-s")
                (lambda () (interactive)
                  (if defining-kbd-macro (isearch-forward) (swiper-thing-at-point))))

(global-set-key (kbd "C-TAB") 'other-window)
(global-set-key (kbd "<delete>") 'delete-forward-char-dwim)
(global-set-key (kbd "<backspace>") 'delete-backward-char-dwim)
(global-set-key (kbd "C-w") 'select-and-yank-dwim)
(global-set-key (kbd "C-d") 'kill-dwim)
(global-set-key (kbd "C-S-s") 'counsel-git-grep)
(global-set-key (kbd "C-v") 'yank)

(provide 'keybinds)
;;; keybinds.el ends here
