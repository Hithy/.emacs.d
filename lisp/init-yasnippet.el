;;; -*- lexical-binding: t; -*-
(provide 'init-yasnippet)

(require-package 'yasnippet)
(require-package 'yasnippet-snippets)

(add-hook 'prog-mode-hook #'yas-minor-mode)

