;;; keybindings --- my personal key binds.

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

;; Function keys.
(global-set-key (kbd "<f2>") 'counsel-M-x)
(global-unset-key (kbd "<f3>"))
(global-set-key (kbd "C-<return>") 'yas-expand)

(global-set-key (kbd "<f3> <f3>") 'kmacro-start-macro-or-insert-counter)
(global-set-key (kbd "<f3> <f4>") 'kmacro-end-or-call-macro)
(global-set-key (kbd "<f3> b") 'kmacro-bind-to-key)
(global-set-key (kbd "<f3> d") 'elmacro-show-last-macro)
(global-set-key (kbd "<f3> v") 'yas-visit-snippet-file)
(global-set-key (kbd "<f3> n") 'yas-new-snippet)

(global-set-key (kbd "C-<tab>") 'other-window)

(global-set-key (kbd "S-<f1>") 'counsel-bookmark)
(global-set-key (kbd "ESC ESC d") 'bookmark-delete)
(global-set-key (kbd "<mouse-8>") 'previous-buffer)
(global-set-key (kbd "<mouse-9>") 'next-buffer)

(global-set-key (kbd "C-x w") 'kill-this-buffer)
(global-set-key (kbd "C-x s") 'auto-save-visited-mode)
(global-set-key (kbd "C-x M-q") 'auto-fill-mode)
(global-set-key (kbd "C-x <C-tab>") 'aggressive-indent-mode)

(global-set-key (kbd "<f1>") 'imenu)
(global-set-key (kbd "<f9>") 'hs-toggle-hiding)
(global-set-key (kbd "C-<f9>") 'hs-hide-all)
(global-set-key (kbd "S-<f9>") 'hs-show-all)
(global-set-key (kbd "C-j") 'join-line)
(global-set-key (kbd "M-SPC") 'dabbrev-expand)

(global-set-key (kbd "C-c w") 'whitespace-cleanup)

(global-set-key (kbd "M-C") 'string-inflection-upcase)
(global-set-key (kbd "M-c") 'string-inflection-camelcase)
(global-set-key (kbd "C-M-c") 'string-inflection-all-cycle)
(global-set-key (kbd "C-z") 'repeat)

;; delete commands
(global-set-key
 (kbd "C-S-<backspace>")
 (lambda ()
   (interactive)
   (delete-region
    (line-beginning-position)
    (line-end-position))))

(global-set-key (kbd ",") (lambda ()  (interactive) (insert ", ")))

(global-set-key
 (kbd "C-k")
 (lambda ()
   (interactive)
   (delete-region
    (point)
    (line-end-position))))

(global-set-key
 (kbd "C-S-M-<backspace>")
 (lambda ()
   (interactive)
   (delete-region
    (line-beginning-position)
    (line-end-position))
   (yank)))

;; Search commands.
(key-chord-define-global ";;" 'add-semicolon-at-end)
(key-chord-define-global "//" 'comment-dwim-2)
(key-chord-define-global "{}" 'bsd-style-braces)



(add-hook 'org-mode-hook
          (lambda ()
            (key-chord-define org-mode-map ".." 'full-stop)))

(global-set-key (kbd "M-s TAB") 'hs-toggle-hiding)
(global-set-key (kbd "s-,") 'customize)
(global-set-key (kbd "C-x r") 'revert-buffer)
(global-set-key (kbd "C-x C-r") 'auto-revert-mode)

(global-set-key (kbd "s-l") 'lsp)
(define-key elpy-mode-map (kbd "M-q") 'elpy-format-code)

;; (add-hook 'smerge-mode-hook '(lambda ()
;; 							   (define-key smerge-mode-map (kbd "M-<down>") 'smerge-keep-lower)
;; 							   (define-key smerge-mode-map (kbd "M-<up>") 'smerge-keep-upper)
;; 							   (define-key smerge-mode-map (kbd "C-M-=") 'smerge-keep-current)))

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
               '(:word-end . (and
                             (my:before-whitespace)
                             (not (my:after-whitespace)))))

  (add-to-list 'mykie:normal-conditions
               '(:in-quotes . (er--point-inside-string-p)))

(global-unset-key (kbd "C-w"))

(mykie:set-keys nil
  "C-a"
  :default (back-to-indentation)
  :bolp (progn (whitespace-cleanup) (left-char))
  :at-indentation (progn (whitespace-cleanup) (beginning-of-line))

  "C-v"
  :default yank
  :C-u yank-pop
  :bolp yank
  :at-indentation (progn (beginning-of-line) (yank))
  :region (progn (delete-active-region) (yank))

  "C-w"
  :default er/expand-region
  :in-quotes er/mark-inside-python-string
  :region kill-ring-save

  "C-d"
  :default kill-word
  :region kill-region
  :at-indentation kill-whole-line
  :bolp kill-whole-line
  :interword (progn (backward-word) (kill-word 1))
  :eolp (progn (forward-char) (kill-whole-line))

  "C-s"
  :default swiper
  :C-u isearch-forward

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
