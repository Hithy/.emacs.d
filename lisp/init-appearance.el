;;; -*- lexical-binding: t; -*-

(use-package nerd-icons :ensure t :defer t)
(use-package unicode-fonts
  :ensure t
  :config (unicode-fonts-setup))

(use-package doom-modeline
  :ensure t
  :init (setq doom-modeline-buffer-file-name-style 'relative-to-project)
  :config (doom-modeline-mode 1))

(use-package doom-themes
  :ensure t
  :config (load-theme 'doom-vibrant t))

(provide 'init-appearance)
