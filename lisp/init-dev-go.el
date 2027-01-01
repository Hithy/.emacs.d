;;; -*- lexical-binding: t; -*-

;; go-ts-mode-maybe selects go-ts-mode when the Go grammar is installed.
(when (executable-find "gopls")
  (add-hook 'go-ts-mode-hook #'lsp-deferred)
  (add-hook 'go-mode-hook #'lsp-deferred))

(provide 'init-dev-go)
