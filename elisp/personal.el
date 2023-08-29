;;; personal --- my personal function definitions.

;;; Commentary:
;; personal function file

;;; Code:
(defun add-semicolon-at-end ()
  "Insert semicolon at the end of a line."
  (interactive)
  (move-end-of-line 1)
  (insert ";"))

(defun delete-whole-line ()
  "Delete the entire line without putting it in the `kill-ring`."
  (interactive)
  (delete-region
   (line-beginning-position)
   (line-end-position)))

(defun delete-end-of-line ()
  "Delete (i.e. remove without adding to kill ring) from point to end of line."
  (interactive)
  (delete-region (point) (line-end-position)))

;; MyKie
(defun my:before-whitespace ()
  "Return t if the point lies before whitespace."
  (interactive "P")
  (string-match-p "^\\s-+" (buffer-substring-no-properties (point) (line-end-position))))

(defun my:after-whitespace ()
  "Return non-nil if we're after whitespace."
  (interactive "P")
  (string-match-p "\\s-+$" (buffer-substring-no-properties (line-beginning-position) (point))))

(defun my:at-indentation ()
  "Return t if at indentation."
  (interactive "P")
  (string-match-p "^\\s-+$" (buffer-substring-no-properties (line-beginning-position) (point))))

(defun my:interword ()                  ;TODO fix.
  "Return t if inside a word."
  (interactive "P"))

(defun switch-to-minibuffer ()
  "Switch to minibuffer window."
  (interactive)
  (if (active-minibuffer-window)
      (select-window (active-minibuffer-window))
    (error "Minibuffer is not active")))

(defun increment-number-at-point ()     ;TODO add numerical argument.
  "Increment the number at point."
  (interactive)
  (skip-chars-backward "0-9")
  (or (looking-at "[0-9]+")
      (error "No number at point"))
  (replace-match
   (number-to-string
    (1+
     (string-to-number (match-string 0))))))


(defun insert-use-package ()
  "Insert a basic use-package declaration."
  (interactive)
  (progn
    (insert "(use-package ")
    (save-excursion
      (insert "\n  :ensure t)"))))

(defun insert-gsk-kbd ()
  "Insert a basic global set key declaration."
  (interactive)
  (insert "(global-set-key (kbd ) ')"))

(defun is-top-line ()
  "Non-nil if at the top of the buffer."
  (interactive)
  (eq (line-beginning-position) 1))

(when (eq system-type 'darwin)
  (progn
    (customize-set-value 'mac-command-modifier 'super)
    (customize-set-value 'mac-option-modifier 'meta)
    (add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
    (add-to-list 'default-frame-alist '(ns-appearance . dark))))


(defun nav-back ()
  "Navigate back by line."
  (interactive)
  (if (my:at-indentation) (beginning-of-line)
    (if (bolp) (left-char) (back-to-indentation))))

(defun nav-forward ()
  "Navigate forward by line."
  (interactive)
  (if (eolp) (right-char)
    (if (and (bolp) (my:before-whitespace)) (forward-to-indentation 0) (end-of-visual-line))))

(defun kill-dwim ()
  "Kill smartly.

If at the beginning or end of line, kill the whole line.
If in region, kill the region.
If anything else, delete s-exp"
  (interactive)
  (if (use-region-p) (kill-region 0 0 t)
    (if (or (bolp) (eolp) (my:at-indentation)) (kill-whole-line) (kill-sexp))))


(defun delete-forward-char-dwim ()
  "Delete forward smartly.

Delete a single character normally.
Delete a join line if at EOL.
Delete the region (without killing)"
  (interactive)
  (if (use-region-p) (delete-active-region nil)
    (if (eolp) (join-line 1)
      (delete-char 1))))

(defun my:backward-delete-char ()
  "Fuck docstrings."
  (if (fboundp 'ivy-delete-char)  (ivy-backward-delete-char) (delete-char -1)))

(defun delete-backward-char-dwim ()
  "Delete backward smartly.

Delete a single character normally.
Join line if at BOL.
At indentation, `delete-indentation`.
Delete region without killing."
  (interactive)
  (if (use-region-p) (delete-active-region nil)
    (if (my:at-indentation) (delete-indentation)
      (if (bolp) (join-line) (my:backward-delete-char)))))

(defun my:rust:impl ()
  "Add impl block in Rust code."
  (interactive)
  (let
      ((name-of-struct (treesit-node-text
                        (treesit-node-child-by-field-name
                         (treesit-node-inside-p (treesit-node-at (point)) "struct_item") "name") t)))
    (cond
     (name-of-struct
      (treesit-end-of-defun 1)
      (newline)
      (insert "impl ")
      (insert name-of-struct))
     ((and (or (bolp) (my:at-indentation))
           (not (treesit-node-inside-p (treesit-node-at (point)) "function_item")))
      (insert "impl ") (company-complete))
     (t (self-insert-command 1)))))

(defun my:rust:previous-line-docstring-p ()
  "Non-nil if previous line is a rust //! doc-string."
  (interactive)
  (save-excursion
    (forward-line -1)
    (re-search-forward "^//!" (+ 3 (line-end-position)) t)))

;; TODO: replace self-insert-command with this-command-keys

(defun treesit-node-inside-p (node type)
  "Recurse up the tree of nodes to quickly check if a NODE is of TYPE."
  (cond ((null node) nil)
        ((string= type (treesit-node-type node)) node)
        (node (treesit-node-inside-p (treesit-node-parent node) type))))


(defun my:rust:doc ()
  "Add a doc-comment."
  (interactive)
  (progn
    (insert "\n//")
    (insert (if (or (my:rust:previous-line-docstring-p) (is-top-line)) "! " "/ "))
    (indent-for-tab-command)))

(defun my:rust:fn ()
  "Add fn item."
  (interactive)
  (when (or (bolp) (my:at-indentation))
    (insert "fn ")
    (indent-for-tab-command)
    (insert "function() {\n")
    (indent-for-tab-command)
    (save-excursion
      (insert "todo!()\n")
      (indent-for-tab-command)
      (insert "}")
      (indent-for-tab-command))))

(defun my:rust:ok ()
  "Add Ok at the end of the function call."
  (interactive)
  (back-to-indentation)
  (unless (looking-at "Ok") (insert "Ok((") (save-excursion (insert "))"))))

(defun my:org-rust-src ()
  "Add Rust source block."
  (interactive)
  (insert "#+BEGIN_SRC rust\n")
  (save-excursion (insert "\n#+END_SRC")))

(defun my:rust:pub ()
  "Cycle through visibility modifiers for Rust items."
  (interactive)
  (save-excursion
    (back-to-indentation)
    (if (looking-at "pub(crate) ")
        (progn (replace-match "") (indent-for-tab-command))
      (if (looking-at "pub")
          (progn (forward-word) (insert "(crate)"))
        (insert "pub ")))))


(defun select-and-yank-dwim ()
  "Select and yank smartly."
  (interactive)
  (if (use-region-p) (kill-ring-save 0 0 t)
    (if (my:at-indentation) (mark-paragraph)
      (expreg-expand))))

;; (add-hook 'before-save-hook 'whitespace-cleanup)
(setq make-backup-files nil)
(delete-selection-mode)
(defalias 'yes-or-no-p 'y-or-n-p)

(setq revert-without-query '(".*"))
(setq-default tab-width 4)
(global-auto-composition-mode t)
(tool-bar-mode -1)
(abbrev-mode 1)
(defalias 'delete-bookmark 'bookmark-delete)
(setq save-silently t)
(alert "Installing bare necessary packages.")

(use-package bind-key
  :ensure t)

(use-package key-chord
  :ensure t)

(use-package bind-chord
  :ensure t)

(use-package use-package-chords
  :ensure t
  :config (key-chord-mode 1))

(use-package diminish
  :ensure t)

(use-package eldoc
  :ensure t)

(provide 'personal)
;;; personal.el ends here
