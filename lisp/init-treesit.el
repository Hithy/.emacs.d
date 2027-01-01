;;; -*- lexical-binding: t; -*-

(use-package treesit
  :ensure nil
  :when (and (fboundp 'treesit-available-p) (treesit-available-p))
  :config
  ;; Remap only usable grammars.  Never start a download when opening a file.
  (dolist (entry '((c c-mode . c-ts-mode)
                   (cpp c++-mode . c++-ts-mode)
                   (python python-mode . python-ts-mode)
                   (go go-mode . go-ts-mode)))
    (when (treesit-language-available-p (car entry))
      (add-to-list 'major-mode-remap-alist (cdr entry))))
  (when (and (treesit-language-available-p 'c)
             (treesit-language-available-p 'cpp))
    (add-to-list 'major-mode-remap-alist '(c-or-c++-mode . c-or-c++-ts-mode))))

(provide 'init-treesit)
