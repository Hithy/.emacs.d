;;; -*- lexical-binding: t; -*-

(require-package 'yasnippet)
(require-package 'yasnippet-snippets)

(add-hook 'prog-mode-hook #'yas-minor-mode)

(provide 'init-yasnippet)
