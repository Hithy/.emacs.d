;;; -*- lexical-binding: t; -*-

(defun init-go-setup ()
  (init-eglot-ensure "gopls"))

(add-hook 'go-ts-mode-hook #'init-go-setup)
(add-hook 'go-mode-hook #'init-go-setup)

(provide 'init-dev-go)
