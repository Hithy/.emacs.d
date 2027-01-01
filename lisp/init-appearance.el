;;; -*- lexical-binding: t; -*-

(require-package 'nerd-icons)
(require-package 'unicode-fonts)
(require 'unicode-fonts)
(unicode-fonts-setup)

(require-package 'doom-modeline)
(setq doom-modeline-buffer-file-name-style 'relative-to-project)
(doom-modeline-mode 1)
(require-package 'doom-themes)
(load-theme 'doom-vibrant t)

(provide 'init-appearance)
