
;;; init --- Initialization file for Emacs

;;; Commentary:
;; Emacs Startup File --- initialization for Emacs

;;; Code:
(let ((file-name-handler-alist nil))
  (require 'package)
  
  (add-to-list 'package-archives
			   '("melpa" . "http://melpa.org/packages/") t)
  (when (boundp 'package-pinned-packages)
	(setq package-pinned-packages
		  '((org-plus-contrib . "org"))))
  (package-initialize)
  (unless (package-installed-p 'use-package)
	(package-refresh-contents)
	(package-install 'use-package))

  (eval-when-compile
	(require 'use-package))

  (use-package gcmh
	:ensure t)

  (gcmh-mode)

  (add-to-list 'load-path "~/Git/emacs/elisp/")
  (add-to-list 'load-path "~/.emacs.d/elisp/")

  (require 'personal)
  (require 'packages)
  (require 'language-servers)
  (require 'major-modes)
  (require 'appearance)
  (require 'keybinds))

;; (set-frame-font "fira code 10" nil t)
(setq default-frame-alist '((font . "fira code 10")))

(provide 'init)
;;; init.el ends here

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
 '(company-tabnine-context-radius 7500)
 '(company-tabnine-context-radius-after 3000)
 '(company-tabnine-max-restart-count 3)
 '(company-tabnine-no-continue nil)
 '(cursor-type 'bar)
 '(custom-enabled-themes '(app-monochrome-dark))
 '(custom-safe-themes
   '("a229e51309bf8985d078604b83e18f4174416e7ce532f3621bc41e60bf76a77c" "b34cf09afae219c95da49b18cac667c44d0329d5fa21408faec9fe579be68da2" "a8f01c40f3dff702c7abe965692a8b81b4a01b2254a893042b217d945f1689e5" "ee28c4d16cf79a25a89d7dfcb56b8f037b35cbf585968318942804afacf97474" "f9f4273101453056c55b7ac656a761ba1461f23ae328a4246398bb707bdc4167" "ce0980aa47ef36116b9802ea036de6863b022cca6a4e1bc45670ec42d0ee593f" "c0a241c66fd834fd08cd7e4f8aab02c4bfaf424da0a4b3b513c67e3140f5a535" "e182b91e012b8fd78a167e1b84cb7fa8bf9b2645253f712ec895c5355fa335e4" "19b0430d23ac184e56703d99c805505cd8dd92e05e712c6014d267a7bd933323" "30af909a5dffa01f10b390b6bce15438de113ddce3110008edabdcf85776d6f5" "e2af44e52f7e30f71f1cfb59d50da7ed0377477cd43c084d050e00f16c727984" "00d33662eade8b2a575f5721fd465feff3bd9e8c045021a8de87ae339b3d40c2" "8b00c5e3ad318ed0cba5a6cd5278c9bbfb155d0f47f0cca8d29b72fc97766176" "d5ae103a2d82e1281684d98be3a1c5cc14297a89a75efda340d79a30e24dbb50" "8661df60d5ed9c4465bc19847e817335e3c7abf852373de13a3e3452baa9764a" "b5a8fa0bd8621f87b48860e6e4a36aaa66df4a4f744f6b188fff311c58ff06e1" "a218c9c0dbf8ce932b848e460e29c09a42c41d6f3f70ac701cbb8c69fd1f2151" "0d1e5e73bea780a185322ac3513aa244a3a7e2e081ed8b169f650284ee46f1ae" "4b214b0a44ded19b41ac79943185534da598e70b2ca46e45709155b6373851aa" "a768d7033e8dbae0e2414f80f3c3362c1df364d2df2f4e957403870933e01d52" "340657ff451460cba0218257160906d24a3cd9c36a9b84cc0505c4b39f75ec2e" "e906273f29f4ef176fab48adf68b7c234d72c0fd4b247c79e83ca38fcb215da7" "5b452bf083f1c6fbe44483d9426a9af62344bec2db5916062b4b5397b04ec687" "6509b6de7ec42d16a2b9c33977e084089b0770b80d516a82cd2fe63c3723f608" "d9d03f7f71bd8d80bb9061da5366ba6ae40acf120f2aad4c0d0fab1265022594" "da345eb9746f688dd4defe9e057245f31679fd024ddd28a994ee01197f98d97d" "3f18f345c1ab93ecd4faba16c99870abd439b01768a333530fd8d93e2a08b85f" "353e263d814347543ca3b27628ee01b76b888602de24b07929bde91372441b31" "c1879a7fc62b14101895cc87e1fb75fb550c0c7259c38f95b30e79468bbf9542" "37f10d0eba16b1e213d068910fb05e5ee496284da6585d79d52c5681bd526a60" "29bcc60abf0d3c1ccfea98bcc5d979027e7664bd1952c25714dfceb57798fc9a" "9242c9708ec4ff4b74e22733e9fd8f81101dc6466f74b70ca7494bd0143e206c" "1a68724d31a725fef912c58ab7669d9cc93488931d2e7a8056f355916878fff5" "0e385e5b21c14e5c98d868db26d90fc2b058ecdc597b6f2494a514eb1dac84c0" "220ce5a8aa532f7e6d3c16cc1b3160205cb7be0fc76ab95d606e680a64e80640" "04d52036b7e9a0db69246f55834383663594d8ddedcf9f5d83b567b1e04da24e" "3b403d62dd453b4eda7ea7369d518d633a9616cfc81a58c2c804316a0e2ab0a9" "05125543e651a419d1e178699b448f95ae87e36eb1bf27893a1e98fb290c4468" "d74cb8beab6e22fd5b1165fdda8a4d189fab6866e7aab51185dd6f1720990761" "df0dd05a4f0d7aff6431d9ebc0a5504c42a4c3b8ae2281cbb805aaf22e3c1734" "dca49f888afd2ac12e0b1a6cb666c1ba443fcb771d1983ff97a7eae6a1d8a89d" "f49be0fb3acec988f6b36655686949048dc25058e3eda55683a4f96361d879b6" "442125b2e35831dc5a0b64a3a90c30407e6fad9fb45014500517eb126fe13c96" "a55e584f5b2227a0dfa5213daf5ed16c6659294da4a779b2cbb777e2bf8b6987" "529240acb7aeeb19c704710ee4aad6a62d379e3cadc0658e85cd998f8c984473" "119f433adadb8d3a7e5cd72965ab3129e84a3fa2c39d1a3fee79240aa1f5aa1b" "727e5604ff38c4f7bdcabce9f28d530a416a8c2f81a76bd4f085519a1240f731" "a29d489cbb30093719615c456339843ce926c51f74e79d403b99e340c93b9691" "9039600a02851977d6d1327db77b64ed48dc260b96553095aedf1b08eb661c5b" "a0018f248f3e2a4d5c243a02104e9ef2fc6f1845d8407a5fa49bdbb2f2a021b9" "610c74c2950a906eb37c4d0688718371cee199a507c31b78e3f11368b426c172" "064633a2e9ff65bab3d199f1ee967de36ccb61499df25221886cf6d159f79520" "0403ad19877c93fc47e23f2afad638eef21488648915b9d06302e8525fae66cc" "b2ef77ba9ac3f9c927111f1fe1b42872e4223633fbe8d9c6a95cd109515c66b8" "9a6ec4d19850f583fd3eb30cd34eaa2408ae60e79856a351409b1d8940edf7ef" "a727d74fcb2b052137dcb020e7af11ed6b99a1375fd0e53c968ce571255ba1d1" "7ec37aa3610136d8d5b025f5a3fd3467b54b9226d92c3fe0698f944f87345b35" "ae9ddcea0ddb73dd650c16140ddde9e2c526af19c85a9fce757ce8f72189a4aa" "d7e9e80921f43635f9d7a104247cc03d1636b6b9ca5c773ebed4c6196512ea7c" "851afbbe735446aad9eb459df406e0b6b8f3e5f7352c67a3945adea331e4fc85" "69e9ff04ca3eebe2c0d0c5fea3ca0ab9533aeec70f856c981080dfa6cfee569b" "ac5a13679c36d4eef822a58b60cf1074caf0b79fe2902341c78e71b7a29eb977" "10f7559610945c5671b2459d213efb71a4cd90c9880bf4518658259bdd392f2d" "0c2cab8edfb44d85b97756965ea541e259d95b362f2eca57bf46d4e3e98182bc" "899db7784d2fbe93de037e74b7a4857747e576b4e14045581a515175665d36b3" "dde28009367bed526ed86b6f426b958ab5973a5ac1a83604a9f625eb88035de1" "f3cedf02c8aad248dd0c6e5ec32a64a9f9c82521d9aa1aa0d220ccdafca3cba7" "181071ae099f2a5996ebf21f3283a793ed2c5f7df411fe8f5c82a6e3c3e30da4" "fe4d764da16bba9e7ce2f67743e2d9ac06142caede45e0b6d6558c0cb66e5795" "8ebc4818253a9a49fb3f7d94b96de9da3f05e1b78e921c1c541705d6c316aabb" "9420568268cdbe3665c4005ae1e8e1af29de4362ce4eb414500eb90e9a553303" "ec3237e77b6681454a6a72b78db25d716bec8f85d3f1ee3fcbb805d30b7f473a" "45b872fef28b4035f7a4f21b21523ff334e04f5668301f99fb8d492d0e833898" "41e07388ba81ac5d2ee1b7cbb4419d72686b9c851ef814d7c7e76c14d319c28d" "b958e95014dd181a8dcfa1fa620ea9f21f07f19702b27ecc1a24910f845782e2" "3d051ccf936d39aee3857b7aaad2ef7c05599c26f10daebaa418b7a8c7a4f2ad" "b47fd9283967d12529158accf2771e79c1f9b79a4a0985559ebe93711d236d89" "199e4322913d169c600286c4c919423a5e305f3eb19fdefb9ec41a70a2608932" "82370e666666534055968ff44f4121ec9fc23b615db57fc7c47002525796d156" "a702418a42d578a9620e03b57bed5f53efb57e5e1f614dd6df6347d0e573543b" "80b29558fb5a5f95028337daca02bf8822b3d2d4cfb76a3501596dabbef3474e" "474786ebd42e9a13cb5226be80fb633953d96e243063c340dda927e45fcef867" "46ff9e0f948cb0b9c7863ba14b2dd175b9c031cea72a85b378d72f51f07db41a" "c88c16eeb9336ce7a05311ec3285b7fc65615c0203ca2a5a1318a59098224857" "a207ac1d26350d3ac5b886cd4da1dadf17b8bfedf55a8ad212bc22daa4a45555" "5d4c388f134c808b30eeed11fd19118cb524bf7a25b7a372807ed2396679444f" "cdfddcbbe5d9cdbb2d49675780a4da081e7a8145b1f2e4675e1f07894821acd8" "1b1e794831b03e1fe38cbdb7bcf1e629126a362740d5cd34233411f2c8081041" "4672cc7654702b8f7fb54ca44aa156f070d97a20cbd932f39df90dd1aa8b6e34" "3e401be5acf80d797e221b408e446c3c5a2e61ce3c0ac9ef0442a906628ae5ec" "c8694eefc2ef7d2b90bde4a28493bb9e58f05071590f6360c8cc1039822ab1dd" "65557c9487c3dfe8f273c5374958ece4e6ca440dd54aa60dc2c73737ea37226f" "5d1799c0efb7e69a741e75d2ce7991011a8781de5ca03685f598067f5ceb0802" "00cbecc715e7cdf7f8ba05d6638e97f3373b3e2ad8830c3f09b2e7d409f10b83" "21d412f7d8b4909218975ad9aa4f9c264badb43dea882b6acf826c6a886653f1" "59ca0f1b4295419e598aa0caa44b8d6f2e2167b43a210844056eab639564c19c" default))
 '(expand-region-smart-cursor t)
 '(flyspell-issue-message-flag nil)
 '(global-tree-sitter-mode t)
 '(indent-tabs-mode nil)
 '(ivy-mode t)
 '(lsp-ui-doc-show-with-cursor nil)
 '(lsp-vetur-format-options-use-tabs nil)
 '(magit-section-visibility-indicator '("…" . t))
 '(org-edit-src-auto-save-idle-delay 3)
 '(org-edit-src-turn-on-auto-save t)
 '(org-export-backends '(ascii html icalendar latex man md odt org texinfo))
 '(org-export-creator-string "Aleksandr Petrosyan")
 '(org-export-in-background t)
 '(package-selected-packages
   '(capf-autosuggest beacon editorconfig magit-libgit kotlin-mode org-superstar paradox logview logview-mode flymake-hadolint json-mode vmd-mode flymd flymd-flyit evil-mode evil coverlay git-grep string-inflection edit-indirect hl-fill-column cargo-mode cargo-el markdown-toc dockerfile-mode docker-mode virtual-auto-fill which-key gcmh zoom yasnippet-snippets yaml-mode use-package-chords syntactic-close smartparens rustic rust-mode rainbow-delimiters origami nix-mode mykie multiple-cursors magit lsp-ui importmagic helm-lsp helm-company fold-dwim flycheck expand-region elpygen elpy elmacro doom-modeline diminish counsel company-tabnine company-quickhelp company-qml comment-dwim-2 cdlatex ccls auctex aggressive-indent))
 '(paradox-github-token t)
 '(prettify-symbols-unprettify-at-point t)
 '(revert-without-query nil)
 '(rustic-ansi-faces
   ["black" "red3" "red3" "yellow3" "blue2" "magenta3" "cyan3" "white"])
 '(rustic-cargo-bin "cargo")
 '(rustic-cargo-check-arguments "--workspace --benches --tests --examples")
 '(rustic-default-test-arguments "--workspace")
 '(rustic-format-on-save nil t)
 '(rustic-lints-arguments "clippy --workspace --benches --tests --all-features")
 '(rustic-list-project-buffers-function 'rustic-project-buffer-list)
 '(sp-autoinsert-pair nil)
 '(sp-autoskip-closing-pair nil)
 '(sp-wrap-entire-symbol 'globally))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dired-directory ((t (:box (:line-width (2 . 2) :color "grey75" :style released-button)))))
 '(ivy-current-match ((t (:extend t :background "#777" :foreground "white"))))
 '(magit-diff-added ((t (:extend t :foreground "#22aa22"))))
 '(magit-diff-their-highlight ((t (:inherit magit-diff-added-highlight))))
 '(rainbow-delimiters-depth-1-face ((t (:inherit rainbow-delimiters-base-face))))
 '(rainbow-delimiters-depth-2-face ((t (:inherit rainbow-delimiters-base-face :weight bold))))
 '(rainbow-delimiters-depth-3-face ((t (:inherit rainbow-delimiters-base-face)))))
