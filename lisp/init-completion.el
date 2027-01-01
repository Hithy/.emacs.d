;;; -*- lexical-binding: t; -*-

;; Minibuffer completion is separate from completion inside editing buffers.
(use-package vertico
  :ensure t
  :config (vertico-mode 1))

(use-package orderless
  :ensure t
  :config
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides
        '((file (styles basic partial-completion))
          (eglot-capf (styles basic orderless)))))

(defun init-search-symbol ()
  "Start a line search with the symbol at point."
  (interactive)
  (consult-line (when-let* ((word (get-string-at-point)))
                  (regexp-quote word))))

(use-package consult
  :ensure t
  :commands (consult-line consult-xref)
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)
         ("C-c f" . init-search-symbol)
         ("s-s" . init-search-symbol))
  :init
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref))

;; M-x and C-x C-f now use the standard commands with Vertico.
(keymap-global-set "<f1> f" #'describe-function)
(keymap-global-set "<f1> v" #'describe-variable)
(keymap-global-set "<f1> l" #'find-library)
(keymap-global-set "<f2> i" #'info-lookup-symbol)
(keymap-global-set "<f2> u" #'insert-char)

(defun init-completion-enable-auto ()
  "Allow automatic completion in the language buffers set up here."
  (setq-local corfu-auto t))

(use-package corfu
  :ensure t
  :demand t
  :init
  (setq global-corfu-minibuffer nil
        corfu-auto-delay 0.15
        corfu-auto-prefix 2
        corfu-cycle t)
  :config (global-corfu-mode 1)
  :hook ((c-mode c++-mode objc-mode c-ts-mode c++-ts-mode
          go-mode go-ts-mode python-base-mode) . init-completion-enable-auto))

(provide 'init-completion)
