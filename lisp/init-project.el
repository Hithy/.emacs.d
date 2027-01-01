;;; -*- lexical-binding: t; -*-

(use-package projectile
  :ensure t
  :hook (after-init . projectile-mode)
  :init
  (setq projectile-indexing-method 'alien
        projectile-enable-caching t)
  :config
  (keymap-set projectile-mode-map "C-c p" 'projectile-command-map))

(use-package magit :ensure t :defer t)

(provide 'init-project)
