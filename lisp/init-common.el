;;; -*- lexical-binding: t; -*-

(defun get-string-at-point ()
  (thing-at-point 'symbol t))

(defvar-local current-highlight-regexp nil)

(defun highlight-word-at-point ()
  "Toggle highlighting for the symbol at point in this buffer."
  (interactive)
  (let* ((word (get-string-at-point))
         (pattern (and word (regexp-quote word))))
    (when current-highlight-regexp
      (unhighlight-regexp current-highlight-regexp))
    (setq current-highlight-regexp
          (unless (equal pattern current-highlight-regexp) pattern))
    (when current-highlight-regexp
      (highlight-regexp current-highlight-regexp))))

(defun create-scratch-buffer ()
  (interactive)
  (switch-to-buffer (get-buffer-create "*scratch*"))
  (lisp-interaction-mode))

(provide 'init-common)
