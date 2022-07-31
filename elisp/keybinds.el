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
(global-set-key (kbd "<f3> d") 'elmacro-show-last-macro)
(global-set-key (kbd "<f3> v") 'yas-visit-snippet-file)
(global-set-key (kbd "<f3> n") 'yas-new-snippet)

(global-set-key (kbd "ESC ESC d") 'bookmark-delete)
(global-set-key (kbd "C-x w") 'kill-this-buffer)
(global-set-key (kbd "C-x s") 'auto-save-visited-mode)
(global-set-key (kbd "C-x M-q") 'auto-fill-mode)
(global-set-key (kbd "C-j") 'join-line)
(global-set-key (kbd "C-c w") 'whitespace-cleanup)
(global-set-key (kbd "C-z") 'universal-argument)

(key-chord-define-global ";;" 'add-semicolon-at-end)
(key-chord-define-global "{}" 'bsd-style-braces) ;TODO: buggy fn.
(key-chord-define-global [?\C-h ?\C-h] 'help)
(key-chord-define-global [?\C-r ?\C-r] 'revert-buffer)

(global-set-key (kbd "s-,") 'customize)
(global-set-key (kbd "C-x r") 'revert-buffer)
(global-set-key (kbd "C-x C-r") 'auto-revert-mode)

(global-set-key (kbd "s-l") 'lsp)

;; MyKie
(defun my:before-whitespace ()
  "Return t if the point lies before whitespace."
  (interactive "P")
  (string-match-p "^\\s-+" (buffer-substring-no-properties (point) (point-at-eol))))

(defun my:after-whitespace ()
  "Return non-nil if we're after whitespace."
  (interactive "P")
  (string-match-p "\\s-+$" (buffer-substring-no-properties (point-at-bol) (point))))

(defun my:at-indentation ()
  "Return t if at indentation."
  (interactive "P")
  (string-match-p "^\\s-+$" (buffer-substring-no-properties (point-at-bol) (point))))

(defun my:interword ()                  ;TODO fix.
  "Return t if inside a word."
  (interactive "P"))


(add-to-list 'mykie:normal-conditions
             '(:before-space . (my:before-space)))

(add-to-list 'mykie:normal-conditions
             '(:before-whitespace . (my:before-whitespace)))

(add-to-list 'mykie:normal-conditions
             '(:after-whitespace . (my:after-whitespace)))

(add-to-list 'mykie:normal-conditions
             '(:at-indentation . (my:at-indentation)))

(add-to-list 'mykie:normal-conditions
             '(:interword . (and
                             (not (my:before-whitespace))
                             (not (my:after-whitespace)))))

(add-to-list 'mykie:normal-conditions
             '(:word-begin . (and
                              (not (my:before-whitespace))
                              (my:after-whitespace))))

(add-to-list 'mykie:normal-conditions
             '(:word-end . (and
                            (my:before-whitespace)
                            (not (my:after-whitespace)))))
(add-to-list 'mykie:normal-conditions
             '(:macro . defining-kbd-macro))


(add-to-list 'mykie:normal-conditions
             '(:in-quotes . (er--point-inside-string-p)))


(mykie:set-keys nil
  "C-a"
  :default (back-to-indentation)
  :bolp (progn (whitespace-cleanup) (left-char))
  :at-indentation (progn (whitespace-cleanup) (beginning-of-line))
  :C-u beginning-of-buffer

  "C-w"
  :default er/expand-region
  :in-quotes er/mark-inside-python-string
  :at-indentation mark-paragraph
  :region kill-ring-save

  "<mouse-8>"
  :default previous-buffer

  "<mouse-9>"
  :default next-buffer

  "C-<mouse-8>"
  :default (progn (bookmark-jump "history") (bookmark-delete "history"))

  "C-<mouse-9>"
  :default (bookmark-set-no-overwrite "history" t)

  "<f1>"
  :default imenu
  :at-indentation counsel-bookmark
  :region hs-toggle-hiding

  "C-v"
  :default yank
  :C-u yank-pop
  :bolp yank
  :at-indentation (progn (beginning-of-line) (yank))
  :before-whitespace (progn (insert " ") (yank))
  :interword (progn (forward-word 1) (insert " ") (yank))
  :region (progn (delete-active-region) (yank))

  "C-<tab>"
  :default other-window
  :bobp delete-window
  ;; TODO, figure out how to tell if only one.

  "<f2>"
  :default counsel-M-x
  :bobp counsel-major
  :minibuffer keyboard-quit

  "C-d"
  :default kill-word
  :bolp kill-whole-line
  :eolp (progn (forward-char) (kill-whole-line))
  :region kill-region
  :at-indentation kill-whole-line
  :word-begin (sp-kill-sexp)
  :word-end (kill-word -1)
  :interword (progn (backward-word) (kill-word 1))
  :C-u kill-whole-line

  "C-e"
  :default end-of-visual-line

  "C-s"
  :default swiper
  :macro isearch-forward
  :region swiper-all-thing-at-point

  "C-S-s"
  :default counsel-git-grep
  :C-u git-grep
  :region projectile-replace

  "C-S-d"
  :default delete-end-of-line
  :eolp kill-whole-line

  "C-e"
  :default end-of-visual-line
  :eolp right-char
  :bolp (if (my:before-whitespace)
            (forward-to-indentation 0) (end-of-visual-line))
  :repeat end-of-line

  "<backspace>"
  :default (ivy-backward-delete-char)
  :region (delete-active-region)
  :at-indentation (delete-indentation)
  :bolp (progn (whitespace-cleanup) (backward-delete-char 1))

  "<delete>"
  :default (delete-char 1)
  :region (delete-active-region)
  :eolp (join-line 1)

  "C-("
  :default (insert "(")
  :in-quotes (insert "(")
  :eolp (progn (insert "(") (save-excursion (insert ")")))
  :at-indentation (save-excursion (insert "(") (end-of-line) (insert ")"))
  :word-begin (save-excursion (insert "(") (sp-forward-sexp) (insert ")"))
  :interword (save-excursion (forward-word 1) (insert "(") (sp-forward-sexp) (insert ")"))

  ","
  :default (insert ",")
  :eolp (insert ",")
  :at-indentation (insert ",")
  :in-quotes (insert ",")
  :interword (progn (sp-forward-sexp) (insert ","))
  :word-begin (progn (left-char) (insert ",") (left-char))
  ;; TODO: comma separate for region


  "C-)"
  :default (insert ")")
  :in-quotes (insert ")")
  :eolp (save-excursion (insert ")") (back-to-indentation) (insert "("))
  :word-end (save-excursion (insert ")") (sp-backward-sexp) (insert "("))
  :interword (save-excursion
               (forward-word) (insert ")")
               (left-char) (sp-backward-sexp 2) (insert "("))

  "<C-[>"
  :default (insert "[")
  :in-quotes (insert "[")
  :eolp (progn (insert "[") (save-excursion (insert "]")))
  :at-indentation (save-excursion (insert "[") (end-of-line) (insert "]"))
  :word-begin (save-excursion (insert "[") (sp-forward-sexp) (insert "]"))
  :interword (save-excursion (insert "[") (sp-forward-sexp) (insert "]"))

  "C-]"
  :default (insert "]")
  :in-quotes (insert "]")
  :eolp (save-excursion (insert "]") (back-to-indentation) (insert "["))
  :word-end (save-excursion (insert "]") (sp-backward-sexp) (insert "["))
  :interword (save-excursion
               (forward-word) (insert "]")
               (left-char) (sp-backward-sexp 2) (insert "[")))

(provide 'keybinds)
;;; keybinds.el ends here
