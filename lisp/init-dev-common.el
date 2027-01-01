;;; -*- lexical-binding: t; -*-

(keymap-global-set "C-c c" #'recompile)
(when (executable-find "rg")
  (use-package ripgrep :ensure t :defer t))

(provide 'init-dev-common)
