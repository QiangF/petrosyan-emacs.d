;;; keybinds --- my personal keybinds.

;;; Commentary:

;;; Code:

;; Less insane defaults:
(require 'personal)
(require 'packages)

(global-set-key (kbd "<C-wheel-down>") 'nil)
(global-set-key (kbd "<C-wheel-up>") 'nil)
(global-unset-key (kbd "s-k"))

;; Bringing emacs into the 21-st century
(define-key input-decode-map [?\C-i] (kbd "<C-i>"))
(define-key input-decode-map [?\C-m] (kbd "<C-m>"))
(define-key input-decode-map [?\C-\[] (kbd "<C-[>"))
(define-key input-decode-map (kbd "C-S-SPC") (kbd "<C-S-SPC>"))
(define-key input-decode-map (kbd "C-S-s") (kbd "<C-S-s>"))

;; ;; Main keybinds for C++
;; (define-key c++-mode-map (kbd "<C-[>") 'bsd-style-braces)
;; (define-key c-mode-map (kbd "<C-[>") 'bsd-style-braces)
;; (define-key c++-mode-map (kbd "C-;") 'add-semicolon-at-end)
;; (define-key c-mode-map (kbd "C-;") 'add-semicolon-at-end)

;; ;; Global Keybindings for ``very'' useful stuff
;; (global-set-key (kbd "<f5>") 'compile)
;; (global-set-key (kbd "s-<backspace>")'kill-whole-line)

;; Function keys.
(global-set-key (kbd "<f2>") 'counsel-M-x)
(global-unset-key (kbd "<f3>"))
(global-set-key (kbd "C-<return>") 'yas-expand)
(global-set-key (kbd "<f3> <f3>") 'kmacro-start-macro-or-insert-counter)
(global-set-key (kbd "<f3> <f4>") 'kmacro-end-or-call-macro)
(global-set-key (kbd "<f3> b") 'kmacro-bind-to-key)
(global-set-key (kbd "<f3> d") 'elmacro-show-last-macro)
(global-set-key (kbd "C-<tab>") 'other-window)
(global-set-key (kbd "ESC ESC <f1>") 'counsel-bookmark)
(global-set-key (kbd "ESC <f1>") 'imenu)
(global-set-key (kbd "<mouse-8>") 'previous-buffer)
(global-set-key (kbd "<mouse-9>") 'next-buffer)


(global-set-key (kbd "C-x w") 'kill-this-buffer)
(global-set-key (kbd "C-x s") 'auto-save-visited-mode)
(global-set-key (kbd "C-x M-q") 'auto-fill-mode)
(global-set-key (kbd "C-x <C-tab>") 'aggressive-indent-mode)
(global-set-key (kbd "C-j") 'join-line)
(global-set-key (kbd "M-SPC") 'dabbrev-expand)
(global-set-key (kbd "ESC ESC RET") 'evil-mode)

(global-set-key (kbd "s-a") 'er/expand-region)
(global-set-key (kbd "s-q") 'save-buffers-kill-terminal)

(define-key python-mode-map (kbd "<f1>") 'run-python)
;; Yank commands.
(global-unset-key (kbd "C-w"))

(global-set-key (kbd "C-z") 'repeat)

(global-set-key (kbd "C-S-<backspace>") (lambda () (interactive) (delete-region (line-beginning-position) (line-end-position))))
(global-set-key (kbd "C-k") (lambda () (interactive) (delete-region (point) (line-end-position))))
(global-set-key (kbd "C-S-M-<backspace>") (lambda () (interactive) (delete-region (line-beginning-position) (line-end-position)) (yank)))
;; (define-key company-mode-map (kbd "C-SPC") 'helm-company)
;; (define-key company-active-map (kbd "C-SPC") 'helm-company)

;; Search commands.
(key-chord-define-global ";;" 'add-semicolon-at-end)
(key-chord-define-global "{{" 'bsd-style-braces)
(key-chord-define-global "@@" 'set-mark-command)
(key-chord-define-global "}}" 'universal-argument)
(key-chord-define-global "//" 'comment-dwim-2)
;; (key-chord-define org-mode-map ".." 'full-stop)
(add-hook 'org-mode-hook
          (lambda ()
            (define-key org-mode-map (kbd ".") 'full-stop)))

(global-set-key (kbd "M-s TAB") 'hs-toggle-hiding)
(global-set-key (kbd "s-,") 'customize)
(global-set-key (kbd "C-x r") 'revert-buffer)
(global-set-key (kbd "C-x C-r") 'auto-revert-mode)

(global-set-key (kbd "s-l") 'lsp)
(define-key elpy-mode-map (kbd "M-q") 'elpy-format-code)
;; (define-key elpy-mode-map (kbd "s-e f") 'elpy-refactor-extract-function)
;; (define-key elpy-mode-map (kbd "s-e v") 'elpy-refactor-extract-variable)
;; MyKie
(defun my:before-space ()
  "See if there is whitespace before the point."
  (interactive "P")
  (eq ?\s (char-after)))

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

(defun my:interword ()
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
               '(word-end . (and
                             (my:before-whitespace)
                             (not (my:after-whitespace)))))

  (add-to-list 'mykie:normal-conditions
               '(:in-quotes . (er--point-inside-string-p)))

(mykie:set-keys nil
  "C-a"
  :default (back-to-indentation)
  :bolp (progn (whitespace-cleanup) (left-char))
  :at-indentation (progn (whitespace-cleanup) (beginning-of-line))

  "C-v"
  :default yank
  :C-u yank-pop
  :region (progn (delete-active-region) (yank))
  
  "C-w"
  :default er/expand-region
  :in-quotes er/mark-inside-python-string
  :C-u er/expand-region
  :region kill-ring-save

  "C-d"
  :default kill-word
  :region kill-region
  :at-indentation kill-whole-line
  :interword (progn (backward-word) (kill-word 1))
  :eolp (progn (forward-char) (kill-whole-line))

  "C-s"
  :default swiper
  :C-u isearch-forward

  "s-k s-l"
  :default local-set-key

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
