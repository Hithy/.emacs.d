;;; -*- lexical-binding: t; -*-

(require 'cl-lib)

(defvar init-python-ignore-regxp '("share_protocol")
  "Literal path fragments excluded from Python language services.")

(defun init-python-server ()
  "Prefer an existing Pyright installation, then the Emacs-local copy."
  (let ((local (expand-file-name "var/pyright/node_modules/pyright/langserver.index.js"
                                 user-emacs-directory)))
    (cond ((executable-find "pyright-langserver") '("pyright-langserver" "--stdio"))
          ((executable-find "basedpyright-langserver") '("basedpyright-langserver" "--stdio"))
          ((and (file-readable-p local) (executable-find "node"))
           (list "node" local "--stdio"))
          ((executable-find "pylsp") '("pylsp")))))

(setq-default eglot-workspace-configuration
              '(:python (:analysis (:extraPaths ["./script" "./data" "./pycharm/stubs" "./logic"]))))

(with-eval-after-load 'eglot
  (when-let* ((server (init-python-server)))
    (add-to-list 'eglot-server-programs
                 (cons '(python-mode python-ts-mode) server))))

(defun init-python-excluded-project (dir)
  "Keep excluded buffers out of an Eglot session already running for the repo."
  (when (bound-and-true-p eglot-lsp-context)
    (cons 'init-python-excluded dir)))

(with-eval-after-load 'project
  (cl-defmethod project-root ((project (head init-python-excluded)))
    (cdr project)))

(defun python-dev-init ()
  (setq-local indent-tabs-mode t
              python-indent-offset 8)
  (when (and buffer-file-name (not (file-remote-p buffer-file-name)))
    (if (let ((case-fold-search (eq system-type 'windows-nt)))
          (cl-some (lambda (pattern)
                     (string-match-p (regexp-quote pattern) buffer-file-name))
                   init-python-ignore-regxp))
        (progn
          (setq-local eglot-extend-to-xref nil)
          (add-hook 'project-find-functions #'init-python-excluded-project -90 t))
      (when (init-python-server)
        (eglot-ensure)))))

(use-package python
  :ensure nil
  :hook ((python-mode python-ts-mode) . python-dev-init))

(provide 'init-python)
