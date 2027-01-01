;;; -*- lexical-binding: t; -*-

(use-package clang-format :ensure t :defer t)

(defvar init-cxx-clice-program (executable-find "clice")
  "Path to clice for C++ buffers, or nil to use clangd.")

(with-eval-after-load 'eglot
  (when init-cxx-clice-program
    ;; Keep C and C++ servers separate even when C is opened first.
    (add-to-list 'eglot-server-programs '((c-mode c-ts-mode objc-mode) . ("clangd")))
    (add-to-list 'eglot-server-programs
                 (list '((c++-mode :language-id "cpp") (c++-ts-mode :language-id "cpp"))
                       init-cxx-clice-program "serve"))))

(defun init-cxx-setup ()
  "Use the same tab width in both C family implementations."
  (setq-local indent-tabs-mode t
              tab-width 4)
  (unless (derived-mode-p 'c-ts-base-mode)
    (setq-local c-basic-offset 4)
    (c-set-offset 'substatement-open 0))
  (init-eglot-ensure
   (if (and init-cxx-clice-program (derived-mode-p 'c++-mode 'c++-ts-mode))
       init-cxx-clice-program
     "clangd")))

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
