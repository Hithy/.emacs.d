;;; -*- lexical-binding: t; -*-

(require-package 'clang-format)

(defun init-cxx-setup ()
  "Apply the C family style and start clangd for file buffers."
  (setq-local indent-tabs-mode t
              c-basic-offset 4
              tab-width 4
              lsp-diagnostics-provider :flycheck)
  (c-set-offset 'substatement-open 0)
  (when (and buffer-file-name (executable-find "clangd"))
    (require 'clang-format)
    (lsp-deferred)))

(dolist (hook '(c-mode-hook c++-mode-hook objc-mode-hook))
  (add-hook hook #'init-cxx-setup))

(setq-default flycheck-disabled-checkers '(c/c++-clang c/c++-cppcheck c/c++-gcc))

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

(with-eval-after-load 'cc-mode
  (keymap-set c++-mode-map "C-c c" #'cxx-run))

(provide 'init-dev-cxx)
