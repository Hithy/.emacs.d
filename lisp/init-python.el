;;; init-python.el --- Python development configuration -*- lexical-binding: t; -*-

(require 'cl-lib)

(when (fboundp 'require-package)
  (require-package 'lsp-pyright))
(require 'lsp-pyright nil t)

(defvar init-python-ignore-regxp '("share_protocol")
  "Substrings of file paths excluded from Python LSP and Flycheck.")

(defun check_python_file_need_lsp (file_path)
  "Return non-nil when FILE_PATH should enable Python LSP and Flycheck."
  (and (stringp file_path)
       (> (length file_path) 0)
       (not (cl-some (lambda (pattern)
                       (string-match-p (regexp-quote pattern) file_path))
                     init-python-ignore-regxp))))

(defun python-dev-init ()
  "Initialize Python editing settings, LSP, and Flycheck for the current buffer."
  (setq-local indent-tabs-mode t)
  (setq-local python-indent-offset 8)
  (when (check_python_file_need_lsp buffer-file-name)
    (setq-local lsp-pyright-extra-paths
                (vector "./script" "./data" "./pycharm/stubs" "./logic"))
    (setq-local lsp-enable-snippet nil)
    (setq-local lsp-diagnostics-provider :none)
    (when (and (fboundp 'lsp-package-path)
               (ignore-errors (lsp-package-path 'pyright)))
      (lsp))
    (when (and (require 'flycheck nil t)
               (flycheck-may-use-checker 'python-pylint))
      (setq-local flycheck-check-syntax-automatically '(save mode-enable))
      (setq-local flycheck-checker 'python-pylint)
      (flycheck-mode 1))))

(add-hook 'python-mode-hook #'python-dev-init)

(provide 'init-python)
;;; init-python.el ends here
