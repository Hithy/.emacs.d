;;; -*- lexical-binding: t; -*-

(defun init-eglot-windows-buffer-path (path)
  "Match a server's uppercase drive letter to an existing buffer's path."
  (if (and (stringp path) (string-match-p "\\`[A-Z]:/" path))
      (let ((local (concat (downcase (substring path 0 1)) (substring path 1))))
        (if (get-file-buffer local) local path))
    path))

(use-package eglot
  :ensure nil
  :commands eglot-ensure
  :init
  (setq eglot-autoshutdown t
        eglot-sync-connect 0)
  :config
  ;; gopls publishes C:/... while Neomacs visits c:/... on Windows.
  (when (eq system-type 'windows-nt)
    (advice-add 'eglot-uri-to-path :filter-return #'init-eglot-windows-buffer-path)))

(defun init-eglot-ensure (program)
  "Start Eglot for local files when PROGRAM is on the current path."
  (when (and buffer-file-name
             (not (file-remote-p buffer-file-name))
             (executable-find program))
    (eglot-ensure)))

(provide 'init-eglot)
