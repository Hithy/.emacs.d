;;; -*- lexical-binding: t; -*-

(use-package clang-format :ensure t :defer t)

(defun init-cxx-setup ()
  "Use the same tab width in both C family implementations."
  (setq-local indent-tabs-mode t
              tab-width 4)
  (unless (derived-mode-p 'c-ts-base-mode)
    (setq-local c-basic-offset 4)
    (c-set-offset 'substatement-open 0))
  (init-eglot-ensure "clangd"))

(use-package cc-mode
  :ensure nil
  :defer t
  :hook ((c-mode c++-mode objc-mode) . init-cxx-setup)
  :bind (:map c++-mode-map ("C-c c" . cxx-run)))

(use-package c-ts-mode
  :ensure nil
  :defer t
  :init (setq c-ts-indent-offset 4
              c-ts-mode-indent-style 'k&r)
  :hook ((c-ts-mode c++-ts-mode) . init-cxx-setup)
  :bind (:map c++-ts-mode-map ("C-c c" . cxx-run)))

(defun init-cxx-cmake-root ()
  "Prefer the repository's top-level CMake project, then the nearest one."
  (let ((root (vc-root-dir)))
    (if (and root (file-exists-p (expand-file-name "CMakeLists.txt" root)))
        root
      (locate-dominating-file default-directory "CMakeLists.txt"))))

(defun init-cxx-file-command (source)
  "Build and run a single C++20 SOURCE file."
  (let* ((suffix (if (eq system-type 'windows-nt) ".exe" ".out"))
         (output (concat (file-name-sans-extension source) suffix))
         (program (shell-quote-argument output)))
    (format "clang++ -std=c++20 %s -o %s && %s"
            (shell-quote-argument source) program program)))

(defun cxx-run ()
  "Build the CMake project or compile and run the current file."
  (interactive)
  (unless buffer-file-name
    (user-error "Save the C++ file before compiling"))
  (let* ((root (init-cxx-cmake-root))
         (default-directory (or root default-directory))
         (command (if root
                      (concat "cmake -P "
                              (shell-quote-argument
                               (expand-file-name "lisp/cxx-build.cmake"
                                                 user-emacs-directory)))
                    (init-cxx-file-command buffer-file-name))))
    (compile command)))

(provide 'init-dev-cxx)
