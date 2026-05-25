(setq user-emacs-directory "~/.config/emacs")
(when (fboundp 'startup-redirect-eln-cache)
  (startup-redirect-eln-cache "~/.config/emacs/eln-cache"))
(require 'package) ;; package manager
(setq package-archives
      ;; community repo:
      '(("melpa" . "https://melpa.org/packages/")
      ;; official repo
      ("elpa"  . "https://elpa.gnu.org/packages/"))) 
(package-initialize) ;; initialises the packages
(unless package-archive-contents ;; fetches packages
  (package-refresh-contents))
(setq package-check-signature nil) ;; disables checking for signatures

;; Useful macro to declare and configure packages:
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

(defun reload-init ()
  (interactive)
  (load-file user-init-file))

;; Visuals;
(global-display-line-numbers-mode 1)
(global-hl-line-mode 1)
(setq inhibit-startup-screen t)
;; Theme:
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t))


;; Evil:
(use-package evil
  :init
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  (setq-default evil-shift-width 2)
  :config
  (evil-mode 1)
  (evil-set-leader 'normal (kbd "SPC"))
  (evil-define-key 'normal 'global
    (kbd "<leader>wb") #'split-window-below
    (kbd "<leader>wv") #'split-window-right
    (kbd "<leader>wj") #'windmove-down
    (kbd "<leader>wk") #'windmove-up
    (kbd "<leader>wh") #'windmove-left
    (kbd "<leader>wl") #'windmove-right
    (kbd "<leader>wq") #'delete-window
    (kbd "<leader>wt") #'eshell
    (kbd "<leader>ff") #'find-file
    (kbd "<leader>bb") #'switch-to-buffer
    (kbd "<leader>bk") #'kill-buffer

    ;; Emacs
    (kbd "<leader>er") #'reload-init
    ))

(use-package avy
  :config
  (evil-define-key 'normal 'global
    (kbd "<leader>s") #'avy-goto-char-2))

;; Switch between buffers quickly
(use-package vertico
  :init (vertico-mode))
(use-package consult
  :bind ("C-x b" . consult-buffer))

(use-package which-key
  :config
  (which-key-mode)
  (setq which-key-idle-delay 0)
  (setq which-key-idle-secondary-delay 0)
  (which-key-add-key-based-replacements
   "SPC f" "file"
   "SPC w" "window"
   "SPC b" "buffer"
   "SPC l" "LSP"
   "SPC e" "Emacs"
   "SPC g" "Git"
   "SPC p" "project"
   "SPC p p" "switch project"
   "SPC p f" "find file"
   "SPC p s" "search content"
   "SPC p b" "project buffers"))

(use-package magit
  :config
  (evil-define-key 'normal 'global
    (kbd "<leader>gg") #'magit-status))

;; project specific keybinds
(evil-define-key 'normal 'global
  (kbd "<leader>pp") #'tabspaces-switch-or-create-workspace
  (kbd "<leader>pf") #'project-find-file
  (kbd "<leader>ps") #'consult-ripgrep
  (kbd "<leader>pb") #'tabspaces-switch-buffer)

;; inherit PATH in eshell
(use-package exec-path-from-shell
  :config
  (exec-path-from-shell-initialize))

;; Other Stuff:
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(delete-selection-mode 1)
(electric-pair-mode 1) ;; automatically add pairs ("[{}]")
(show-paren-mode 1) ;; highlight the matching bracket when the cursor is on one
(savehist-mode 1) ;; saves minibuffer history across sessions (commands, searches, etc.)
(global-auto-revert-mode 1) ;; reload files on write for non file backed buffers like dired
(fset 'yes-or-no-p 'y-or-n-p) ;; use y and n instead of yes and no
(setq ring-bell-function 'ignore) ;; disable the bell
(setq backup-directory-alist `(("." . "~/.config/emacs/backups")))

;; LSP
(use-package lsp-mode
  :hook ((java-mode kotlin-mode rust-mode) . lsp)
  :commands lsp
  :config)

(use-package rust-mode
  :hook (rust-mode . lsp))

(use-package lsp-java
  :after lsp-mode
  :hook (java-mode . lsp))

(use-package kotlin-mode
  :hook (kotlin-mode . lsp))

(use-package company
  :hook (prog-mode . company-mode))

(use-package tabspaces
  :hook (after-init . tabspaces-mode)
  :custom
  (tabspaces-use-filtered-buffers-as-default t)
  (tabspaces-default-tab "Default")
  (tabspaces-remove-to-default t)
  (tabspaces-session t)           ;; persist across restarts
  (tabspaces-session-auto-restore t))

(use-package flycheck
  :hook (prog-mode . flycheck-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(catppuccin-theme company consult consult-projectile evil
                      exec-path-from-shell flycheck kotlin-mode
                      lsp-java magit project-x projectile rust-mode
                      vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
