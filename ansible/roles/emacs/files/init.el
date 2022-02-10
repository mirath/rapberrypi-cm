;;; init.el --- Summary
;; Base init file for Emacs

;;; Commentary:
;; Mostly managed by the package manager, but some lines are added so certain packages
;; loaded at startup

;;; Code:

;; Added by Package.el.  This must come before configurations of
;; installed packages.  Don't delete this line.  If you don't want it,
;; just comment it out by adding a semicolon to the start of the line.
;; You may delete these explanatory comments.
(package-initialize)

(setq package-archives '(("gnu" . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(ansi-color-names-vector
   ["black" "#d55e00" "#009e73" "#f8ec59" "#0072b2" "#cc79a7" "#56b4e9" "white"])
 '(custom-enabled-themes (quote (deeper-blue)))
 '(package-selected-packages
   (quote
    (ac-octave markdown-mode helm-tramp p4 docker docker-api lxc docker-compose-mode docker-tramp ac-c-headers ac-html ac-js2 auto-dictionary flyspell-correct-popup flyspell-lazy helm-flyspell ac-helm kubernetes kubernetes-tramp auto-complete flycheck flycheck-color-mode-line flycheck-haskell systemd nginx-mode sublimity ansible dockerfile-mode go-mode js2-mode json-mode terraform-mode yaml-mode)))
 '(sublimity-mode t)
 '(tooltip-mode nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(tool-bar-mode -1)

;; Change buffer with arrows
(windmove-default-keybindings 'meta)
(global-set-key (kbd "S-C-<left>") 'shrink-window-horizontally)
(global-set-key (kbd "S-C-<right>") 'enlarge-window-horizontally)
(global-set-key (kbd "S-C-<down>") 'shrink-window)
(global-set-key (kbd "S-C-<up>") 'enlarge-window)

;; Flycheck
(global-flycheck-mode)

;; Autocomplete
(ac-config-default)

;; Backup in one place
(setq backup-directory-alist '(("" . "~/.emacs.d/backups")))
(setq auto-save-file-name-transforms `((".*" "~/.emacs.d/autosaves/" t)))

;; Start maximized
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;; Fix issue that prevents Trapm to connect to Docker containers
(require 'docker-tramp-compat)

(provide 'init)
;;; init.el ends here
