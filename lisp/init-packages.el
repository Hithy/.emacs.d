;;; -*- lexical-binding: t; -*-

(require 'package)
(setq package-archives
      '(("gnu" . "https://mirrors.sjtug.sjtu.edu.cn/emacs-elpa/gnu/")
        ("melpa" . "https://mirrors.sjtug.sjtu.edu.cn/emacs-elpa/melpa/")
        ("melpa-stable" . "https://mirrors.sjtug.sjtu.edu.cn/emacs-elpa/stable-melpa/"))
      package-archive-priorities
      '(("melpa" . 50) ("melpa-stable" . 20) ("gnu" . 10)))

;; Batch startup skips normal package activation.
(when (and noninteractive (null package-activated-list))
  (package-activate-all))

(defun require-package (package)
  "Install PACKAGE only when it is missing."
  (unless (package-installed-p package)
    (package-install package)))

(setq gc-cons-threshold (* 10 1024 1024))

(provide 'init-packages)
