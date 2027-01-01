;;; -*- lexical-binding: t; -*-

(require-package 'projectile)
(require-package 'magit)

(setq projectile-indexing-method 'alien
      projectile-enable-caching t)
(add-hook 'after-init-hook #'projectile-mode)
(with-eval-after-load 'projectile
  (keymap-set projectile-mode-map "C-c p" 'projectile-command-map))

(provide 'init-project)
