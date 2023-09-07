;;; Package --- Summary

;;; Commentary:

;;; Code:
(require 'personal)

(use-package aas
  :hook (rust-ts-mode . aas-activate-for-major-mode)
  :hook (emacs-lisp-mode . aas-activate-for-major-mode)
  :hook (org-mode . aas-activate-for-major-mode)
  :hook (rust-mode . aas-activate-for-major-mode)
  :functions aas-set-snippets
  :config
  (aas-set-snippets 'org-mode
    "]a" "#+AUTHOR: Aleksandr Petrosyan"
    "]t" "#+TITLE: "
    "]d" (lambda () (interactive) (insert "#+DATE: ") (insert (shell-command-to-string "echo -n $(date +%Y-%m-%d)"))))
  (aas-set-snippets 'emacs-lisp-mode
    "]up" #'insert-use-package
    "]fi" #'insert-interactive-defun
    "]k" #'insert-define-key
    )
  (aas-set-snippets 'c-mode-common
    ";;" #'add-semicolon-at-end)
  :ensure t)

(defun insert-interactive-defun ()
  "Insert interactive `defun`."
  (interactive)
  (insert "(defun ")
  (save-excursion
    (insert "()\n\"\"\n(interactive)\n)")))

(defun insert-define-key (key)
  "Insert a `define-key` definition, that is persistent and binds KEY."
  (interactive "KSet key: ")
  (ensure-separate-form)
  (insert "(keymap-set (current-global-map) (kbd \"" (key-description key) "\") '")
  (company-complete))

(defun ensure-separate-form ()
  "Ensure that the form is properly spaced."
  (interactive)
  (when (my:at-indentation) (forward-paragraph) (insert "\n"))
  (when (and (eolp) (not (bolp))) (insert "\n\n")))

(defun insert-use-package ()
  "Insert the name of an uninstalled package as plain text."
  (interactive)
  (let ((packages (mapcar 'car package-archive-contents))
        (installed-packages (mapcar 'symbol-name package-activated-list))
        (package-name ""))
    (setq packages (cl-set-difference packages installed-packages :test 'string=))
    (setq package-name (completing-read "Package name: " packages))
    (ensure-separate-form)
    (insert "(use-package " package-name "\n :ensure t)")))

(provide 'snippets)
;;; snippets.el ends here
