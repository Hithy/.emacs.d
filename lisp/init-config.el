;;; -*- lexical-binding: t; -*-

(setq backup-directory-alist
      `(("." . "~/.emacs.d/backups")))

(require 'init-common)
(require-package 'dashboard)
(require 'dashboard)
(setq dashboard-items '((recents . 5) (bookmarks . 5) (projects . 5)))
(dashboard-setup-startup-hook)

(tool-bar-mode -1)
(menu-bar-mode -1)
(when (display-graphic-p)
  (scroll-bar-mode -1))

(setq-default indent-tabs-mode nil)
(setq scroll-step 1
      scroll-conservatively 10000
      auto-window-vscroll nil)

(keymap-global-set "M-n" #'scroll-up-line)
(keymap-global-set "M-p" #'scroll-down-line)
(keymap-global-set "C-c n" #'create-scratch-buffer)
(dotimes (index 6)
  (let ((number (1+ index)))
    (keymap-global-set (format "M-%d" number)
                       (lambda () (interactive) (tab-bar-select-tab number)))))
(windmove-default-keybindings)

(keymap-global-set "C-c f" #'swiper-isearch-thing-at-point)
(keymap-global-set "C-c SPC" #'set-mark-command)
(keymap-global-set "s-k" (lambda ()
                          (interactive)
                          (when-let* ((word (get-string-at-point)))
                            (kill-new word))))
(keymap-global-set "s-s" (lambda () (interactive) (swiper (get-string-at-point))))
(keymap-global-set "s-h" #'highlight-word-at-point)

(when (eq system-type 'darwin)
  (setq mac-command-modifier 'meta
        mac-option-modifier 'super)
  (require-package 'exec-path-from-shell)
  (exec-path-from-shell-initialize)
  (when (equal (getenv "TERM_PROGRAM") "iTerm.app")
    (defun create-iterm2-map ()
      (dolist (char (append (number-sequence ?a ?z) (number-sequence ?1 ?9)))
        (define-key input-decode-map (format "\e[1;P%c" char)
                    (kbd (format "M-%c" char)))))
    (add-hook 'tty-setup-hook #'create-iterm2-map)))

(provide 'init-config)
