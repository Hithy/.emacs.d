;;; -*- lexical-binding: t; -*-

(require-package 'ivy)
(require-package 'swiper)
(require-package 'counsel)
(require-package 'ivy-xref)

(setq-default ivy-use-virtual-buffers t)
(setq-default ivy-count-format "[%d/%d] ")

(setq xref-show-xrefs-function #'ivy-xref-show-xrefs)

(add-hook 'after-init-hook #'ivy-mode)
(with-eval-after-load 'ivy
  (keymap-global-set "C-s" #'swiper)
  (keymap-global-set "M-x" #'counsel-M-x)
  (keymap-global-set "C-x C-f" #'counsel-find-file)
  (keymap-global-set "<f1> f" #'counsel-describe-function)
  (keymap-global-set "<f1> v" #'counsel-describe-variable)
  (keymap-global-set "<f1> l" #'counsel-find-library)
  (keymap-global-set "<f2> i" #'counsel-info-lookup-symbol)
  (keymap-global-set "<f2> u" #'counsel-unicode-char))

(provide 'init-ivy)
