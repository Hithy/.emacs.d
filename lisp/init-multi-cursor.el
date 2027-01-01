;;; -*- lexical-binding: t; -*-

(require-package 'multiple-cursors)
(keymap-global-set "C-." #'mc/mark-next-like-this)
(keymap-global-set "C-," #'mc/mark-previous-like-this)
(keymap-global-set "C->" #'mc/skip-to-next-like-this)
(keymap-global-set "C-<" #'mc/skip-to-previous-like-this)

(provide 'init-multi-cursor)
