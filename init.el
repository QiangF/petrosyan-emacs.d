;;; init --- Initialisation file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:

;; (setq default-frame-alist '((font . "fira code 12")))

;; FIXME: using lambdas in hooks isn't a good idea

;; nested ifs are mostly replaceable with cond

;; why use setq, global-set-key, add-hook, customize-set-value etc
;; when there are already use-package keywords for these?
(setq read-process-output-max (* 1024 1024))


(defvar first-run nil)
(defun notify-send (message)
  "Send a desktop notification with the given message."
  (interactive (list (read-string "Message: ")))
  (let ((cmd (concat "notify-send "
                     "'" message "'"
                     " -i emacs"
					 " -a Emacs"
                     " -t 5000")))
    (when first-run (shell-command cmd))))


(defvar elpaca-installer-version 0.5)
(defvar elpaca-directory (expand-file-name "elpaca/" user-emacs-directory))
(defvar elpaca-builds-directory (expand-file-name "builds/" elpaca-directory))
(defvar elpaca-repos-directory (expand-file-name "repos/" elpaca-directory))
(defvar elpaca-order '(elpaca :repo "https://github.com/progfolio/elpaca.git"
                              :ref nil
                              :files (:defaults (:exclude "extensions"))
                              :build (:not elpaca--activate-package)))


(notify-send "Bootstrapping package manager")

(let* ((repo  (expand-file-name "elpaca/" elpaca-repos-directory))
       (build (expand-file-name "elpaca/" elpaca-builds-directory))
       (order (cdr elpaca-order))
       (default-directory repo))
  (add-to-list 'load-path (if (file-exists-p build) build repo))
  (unless (file-exists-p repo)
    (make-directory repo t)
	(setq first-run t)
    (when (< emacs-major-version 28) (require 'subr-x))
    (condition-case-unless-debug err
        (if-let ((buffer (pop-to-buffer-same-window "*elpaca-bootstrap*"))
                 ((zerop (call-process "git" nil buffer t "clone"
                                       (plist-get order :repo) repo)))
                 ((zerop (call-process "git" nil buffer t "checkout"
                                       (or (plist-get order :ref) "--"))))
                 (emacs (concat invocation-directory invocation-name))
                 ((zerop (call-process emacs nil buffer nil "-Q" "-L" "." "--batch"
                                       "--eval" "(byte-recompile-directory \".\" 0 'force)")))
                 ((require 'elpaca))
                 ((elpaca-generate-autoloads "elpaca" repo)))
            (progn (message "%s" (buffer-string)) (kill-buffer buffer))
          (error "%s" (with-current-buffer buffer (buffer-string))))
      ((error) (warn "%s" err) (delete-directory repo 'recursive))))
  (unless (require 'elpaca-autoloads nil t)
    (require 'elpaca)
    (elpaca-generate-autoloads "elpaca" repo)
    (load "./elpaca-autoloads")))
(add-hook 'after-init-hook #'elpaca-process-queues)
(elpaca `(,@elpaca-order))

;; Install use-package support
(elpaca elpaca-use-package
  ;; Enable :elpaca use-package keyword.
  (elpaca-use-package-mode)
  ;; Assume :elpaca t unless otherwise specified.
  (setq elpaca-use-package-by-default t))

(elpaca-wait)

(notify-send "Installing essential packages")

(use-package hydra
  :ensure t)

(use-package use-package-hydra
  :after hydra
  :ensure t)

(use-package gcmh
  :ensure t
  :config
  (gcmh-mode)
  :custom
  (gcmh-idle-delay 1))

(use-package bind-key
  :ensure t)

(use-package key-chord
  :ensure t)

(use-package bind-chord
  :ensure t)

(use-package use-package-chords
  :ensure t
  :config (key-chord-mode 1))

(elpaca-wait)

(add-to-list 'load-path "~/.emacs.d/elisp/")

(require 'personal) (elpaca-wait)
(require 'packages) (elpaca-wait)
(require 'major-modes) (elpaca-wait)
(require 'appearance) (elpaca-wait)
(require 'snippets) (elpaca-wait)
(require 'keybinds) (elpaca-wait)

(provide 'init)
;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(tree-sitter-ispell auctex)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
