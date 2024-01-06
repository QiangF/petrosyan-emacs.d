;;; init --- Initialisation file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialisation for Emacs

;;; Code:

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
  (elpaca-use-package-mode)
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
  :delight
  :config (gcmh-mode)
  :custom
  (gcmh-idle-delay 1))

(use-package delight
  :ensure t)

(use-package autorevert
  :elpaca nil
  :delight auto-revert-mode)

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
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("4eebdd2b1f122b769b0b929878fb6c3864fa498856a2cff714039654f13ab628"
	 "848efd5dc23462a9457f4a4d2e01e2b1e71dd4051bd8bc5e7174684ef17ace9b"
	 "4e9d987edca8433311b66e843e301796ae886d45f2bd038706c19679f6589965"
	 "605095edb57e59a076c9bd52974e9c718bcd85c8d1bf6735c4a8c62930353f82"
	 "ac9d98659f27f8bea879e852a0697c558fd6a291baad99397de906ed7dc4bdee"
	 "e5e6c753dead113e3ce5675d191c5df50572ae63d326ed0038befc9ef432732e"
	 "d8b60377219179e3d5d6aee3527747796eb4a2312a374f453045d3fb926e085a"
	 "3be722f66b3651a1fec761a25ed4579e6dde080b90e808f6b98c6248328bed7b"
	 "38058505af850c59772b6adce67080a54660eb8b69a40c8fb1d2f5b6803b44da"
	 "4e00a4a0b5ef14e0be5ee5659e1a31d9429a2d85596eafbe60f1d1715afcdea8"
	 "e4c45cbda71deb0a7e858b3e094e05aed9ac7aa1b2aac362d7dff6c717cd48ce"
	 "ce9352c9d6f23ffe08315227d9fc7efcf6f75702d3af1cf60c6d8a15c0c8e41f"
	 default))
 '(eglot-send-changes-idle-time 2.0)
 '(global-flycheck-eglot-mode t)
 '(global-jinx-mode t)
 '(jinx-camel-modes
   '(java-mode java-ts-mode js-mode js-ts-mode ruby-mode ruby-ts-mode
			   rust-mode rust-ts-mode haskell-mode kotlin-mode
			   swift-mode csharp-mode csharp-ts-mode objc-mode
			   typescript-ts-mode typescript-mode python-mode
			   python-ts-mode dart-mode go-mode go-ts-mode scala-mode
			   groovy-mode solidity-mode))
 '(magit-todos-insert-after '(bottom) nil nil "Changed by setter of obsolete option `magit-todos-insert-at'")
 '(nano-modeline-position 'nano-modeline-footer)
 '(package-selected-packages
   '(html-mode edit-indirect yaml-mode which-key vertico-posframe
			   undo-tree smartparens rainbow-mode rainbow-delimiters
			   projectile org-tree-slide org-modern orderless nix-mode
			   markdown-mode marginalia magit kotlin-mode json-mode
			   hydra gcmh expreg embark-consult editorconfig
			   dockerfile-mode diminish diff-hl delight crdt company
			   cdlatex auctex async aggressive-indent))
 '(safe-local-variable-values
   '((jinx-local-words . "Fira Plex el gmail") (jinx-local-words . "el")
	 (jinx-local-words .
					   "DEs Difftastic Greybeard Petrosyan barba devs dwim emph")
	 (jinx-local-words .
					   "Hyperledger amcl deserialize hasher isunity len sig struct")
	 (jinx-local-words . "Ok Recurse el fn frac impl todo")))
 '(show-trailing-whitespace t))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(fancy-compilation-default-face ((t (:inherit default))))
 '(trailing-whitespace ((t (:underline "blue")))))

