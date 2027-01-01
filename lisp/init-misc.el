;;; -*- lexical-binding: t; -*-

(use-package avy :ensure t :bind ("C-;" . avy-goto-char))
(use-package highlight-symbol
  :ensure t
  :bind (("C-<f9>" . highlight-symbol)
         ("<f9>" . highlight-symbol-next)
         ("M-<f9>" . highlight-symbol-query-replace)))

(keymap-global-set "<f5>" (lambda () (interactive) (revert-buffer nil t)))

(provide 'init-misc)
