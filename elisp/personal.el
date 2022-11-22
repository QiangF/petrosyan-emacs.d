;;; personal --- my personal function definitions.

;;; Commentary:
;; personal function file

;;; Code:
(defun add-semicolon-at-end ()
    "Insert semicolon at the end of a line."
    (interactive)
    (move-end-of-line 1)
    (insert ";"))

(defun bsd-style-braces (beg end)
  "Insert a BSD-style brace at function body.  BEG END."
  (interactive "r")
  (let ((x nil))
    (when mark-active
      (progn
        (kill-region beg end)
        (setq x 1)))
    (progn
      (move-end-of-line 1)
      (c-indent-line-or-region nil nil)
      (insert "{")
      (newline nil 1)
      (newline nil 1)
      (insert "}")
      (c-indent-line-or-region nil nil)
      (forward-line -1)
      (c-indent-line-or-region nil nil))))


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

(defun sudo-save ()
  "Sudo-save the file using TRAMP."
  (interactive)
  (if (not buffer-file-name)
      (write-file (concat "/sudo:root@localhost:" (ido-read-file-name "File:")))
    (write-file (concat "/sudo:root@localhost:" buffer-file-name))))

(defun sudo-before-save-hook ()
  "Hook for sudo save for non-writeable files."
  (unless (file-writable-p buffer-file-name)
    (sudo-save)))

(defun full-stop ()
  "Produce a full stop, fill column and save file."
  (interactive)
  (insert ".")
  (if (eolp)
      (progn
        (org-fill-paragraph)
        (save-buffer)
        (insert " "))
    (progn
      (save-excursion (capitalize-word 1))
      (insert " ")
      (forward-char 1))))

(defun is-top-line ()
   "Non-nil if at the top of the buffer."
   (interactive)
   (eq (line-beginning-position) 1))

(defun previous-line-is-rust-docstring ()
  "Non-nil if previous line is a rust //! doc-string."
  (interactive)
  (save-excursion
    (forward-line -1)
    (re-search-forward "^//!" (+ 3 (line-end-position)) t)))

(if (eq system-type 'darwin)
    (progn
      (customize-set-value 'mac-command-modifier 'super)
      (customize-set-value 'mac-option-modifier 'meta)
      (add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
      (add-to-list 'default-frame-alist '(ns-appearance . dark))))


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


;; Less insane defaults.
(add-hook 'before-save-hook 'sudo-before-save-hook)
;; (add-hook 'before-save-hook 'whitespace-cleanup)
(setq make-backup-files nil)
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

(use-package hl-fill-column
  :ensure t
  :hook (prog-mode . hl-fill-column-mode))

(provide 'personal)
;;; personal.el ends here
