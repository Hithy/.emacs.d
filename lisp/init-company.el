;;; -*- lexical-binding: t; -*-

(require-package 'company)
(add-hook 'after-init-hook #'global-company-mode)
(with-eval-after-load 'company
  (setq-default company-idle-delay 0)
  (setq company-backends (cons 'company-capf (remq 'company-capf company-backends))))

(provide 'init-company)
