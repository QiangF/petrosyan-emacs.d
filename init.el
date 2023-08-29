;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:

;; (setq default-frame-alist '((font . "fira code 12")))

;; FIXME: using lambdas in hooks isn't a good idea

;; nested ifs are mostly replaceable with cond

;; why use setq, global-set-key, add-hook, customize-set-value etc
;; when there are already use-package keywords for these?
(setq read-process-output-max (* 1024 1024))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auth-source-save-behavior nil)
 '(auto-save-default nil)
 '(auto-save-interval 150)
 '(auto-save-timeout 10)
 '(auto-save-visited-interval 1)
 '(auto-save-visited-mode t)
 '(byte-compile-call-tree-sort 'calls+callers)
 '(connection-local-criteria-alist
   '(((:application eshell)
      eshell-connection-default-profile)
     ((:application tramp)
      tramp-connection-local-default-system-profile tramp-connection-local-default-shell-profile)))
 '(connection-local-profile-alist
   '((eshell-connection-default-profile
      (eshell-path-env-list))
     (tramp-connection-local-darwin-ps-profile
      (tramp-process-attributes-ps-args "-acxww" "-o" "pid,uid,user,gid,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" "-o" "state=abcde" "-o" "ppid,pgid,sess,tty,tpgid,minflt,majflt,time,pri,nice,vsz,rss,etime,pcpu,pmem,args")
      (tramp-process-attributes-ps-format
       (pid . number)
       (euid . number)
       (user . string)
       (egid . number)
       (comm . 52)
       (state . 5)
       (ppid . number)
       (pgrp . number)
       (sess . number)
       (ttname . string)
       (tpgid . number)
       (minflt . number)
       (majflt . number)
       (time . tramp-ps-time)
       (pri . number)
       (nice . number)
       (vsize . number)
       (rss . number)
       (etime . tramp-ps-time)
       (pcpu . number)
       (pmem . number)
       (args)))
     (tramp-connection-local-busybox-ps-profile
      (tramp-process-attributes-ps-args "-o" "pid,user,group,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" "-o" "stat=abcde" "-o" "ppid,pgid,tty,time,nice,etime,args")
      (tramp-process-attributes-ps-format
       (pid . number)
       (user . string)
       (group . string)
       (comm . 52)
       (state . 5)
       (ppid . number)
       (pgrp . number)
       (ttname . string)
       (time . tramp-ps-time)
       (nice . number)
       (etime . tramp-ps-time)
       (args)))
     (tramp-connection-local-bsd-ps-profile
      (tramp-process-attributes-ps-args "-acxww" "-o" "pid,euid,user,egid,egroup,comm=abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" "-o" "state,ppid,pgid,sid,tty,tpgid,minflt,majflt,time,pri,nice,vsz,rss,etimes,pcpu,pmem,args")
      (tramp-process-attributes-ps-format
       (pid . number)
       (euid . number)
       (user . string)
       (egid . number)
       (group . string)
       (comm . 52)
       (state . string)
       (ppid . number)
       (pgrp . number)
       (sess . number)
       (ttname . string)
       (tpgid . number)
       (minflt . number)
       (majflt . number)
       (time . tramp-ps-time)
       (pri . number)
       (nice . number)
       (vsize . number)
       (rss . number)
       (etime . number)
       (pcpu . number)
       (pmem . number)
       (args)))
     (tramp-connection-local-default-shell-profile
      (shell-file-name . "/bin/sh")
      (shell-command-switch . "-c"))
     (tramp-connection-local-default-system-profile
      (path-separator . ":")
      (null-device . "/dev/null"))))
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("b1b62d26c901a98472972a3710545cf56d5bad605616d18a9ca3910a84ea586e" "47810ce141ad18f6a022f47f77e0993e17befdc40b6a46a0808b48d14e235663" default))
 '(indent-tabs-mode nil)
 '(magit-todos-insert-after '(bottom) nil nil "Changed by setter of obsolete option `magit-todos-insert-at'")
 '(package-selected-packages
   '(flycheck-posframe consult-company company-posframe vertico-posframe emacs-lisp marginalia vertico-indexed vertico-mouse orderless vertico consult helm expreg org-tree-slide edit-indirect crdt yeetube tabnine ox-reveal epresent corfu swiper tree-sitter all-the-icons qml-mode lsp-mode hydra magit flycheck async company yasnippet bind-chord key-chord ivy olivetti org-modern flycheck-eglot eglot-x eglot zoom yasnippet-snippets yaml-mode which-key vmd-mode use-package-hydra use-package-chords undo-tree tree-sitter-langs tree-sitter-ispell tide string-inflection smartparens scopeline rust-mode rainbow-mode rainbow-delimiters paradox org-superstar nix-mode multiple-cursors magit-todos magit-popup lsp-ui logview kotlin-mode json-mode highlight-indent-guides git-grep gcmh fold-dwim flymake-hadolint fancy-compilation expand-region eshell-syntax-highlighting eshell-git-prompt elpygen elpy elmacro editorconfig drag-stuff doom-modeline dockerfile-mode diminish diff-hl dap-mode coverlay counsel company-try-hard company-tabnine company-quickhelp company-qml comment-dwim-2 cdlatex ccls cargo-transient cargo-mode capf-autosuggest auctex apheleia all-the-icons-dired all-the-icons-completion alert aggressive-indent abridge-diff))
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(tool-bar-mode nil)
 '(warning-suppress-log-types '(((tar link))))
 '(warning-suppress-types '((comp))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dired-directory ((t (:box (:line-width (2 . 2) :color "grey75" :style released-button)))))
 '(eglot-highlight-symbol-face ((t (:inherit highlight))))
 '(eldoc-highlight-function-argument ((t (:inherit highlight)))))

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))

(package-initialize)

(defvar first-run nil)

;; Bootstrap `use-package'
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package)
  (setq first-run t))

(use-package alert
  :ensure t
  :custom (alert-deafult-style 'libnotify))

(when first-run (alert "Fetching packages. Please wait." :style 'libnotify))

(require 'use-package)

(use-package gcmh
  :ensure t
  :custom
  (gcmh-idle-delay 1))

(gcmh-mode)

;;; init.el ends here


(add-to-list 'load-path "~/.emacs.d/elisp/")

(require 'personal)
(require 'packages)
(require 'major-modes)
(require 'appearance)
(require 'keybinds)


(provide 'init)
(when first-run (alert "Done"))
