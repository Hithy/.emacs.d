;;; -*- lexical-binding: t; -*-

(keymap-global-set "C-c c" #'recompile)
(when (executable-find "rg")
  (require-package 'ripgrep))
(require-package 'flycheck)

(provide 'init-dev-common)
