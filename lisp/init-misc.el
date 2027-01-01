;;; -*- lexical-binding: t; -*-

(require-package 'avy)
(keymap-global-set "C-;" #'avy-goto-char)

(require-package 'highlight-symbol)
(keymap-global-set "C-<f9>" #'highlight-symbol)
(keymap-global-set "<f9>" #'highlight-symbol-next)
(keymap-global-set "M-<f9>" #'highlight-symbol-query-replace)
(keymap-global-set "<f5>" (lambda () (interactive) (revert-buffer nil t)))

(provide 'init-misc)
