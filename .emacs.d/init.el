(setq warning-suppress-log-types '((files missing-lexbind-cookie)))
(setq lisp-dir (expand-file-name "lisp" user-emacs-directory))
(setq backups-dir (expand-file-name "backups/" user-emacs-directory))

;; Keep emacs Custom-settings in separate file
(setq custom-file (expand-file-name "custom.el" lisp-dir))
(package-initialize)

;; Set up load path
(add-to-list 'load-path lisp-dir)
(add-to-list 'custom-theme-load-path lisp-dir)

;; Put backup files (ie foo~) in ~/.emacs.d/.
(custom-set-variables
 '(backup-directory-alist
   `(("." . ,backups-dir))))
(make-directory backups-dir t)

(setq inhibit-startup-message t)
(setq ring-bell-function 'ignore)
(setq completion-show-help nil)
(setq compilation-scroll-output 1)
(setq use-short-answers t)
(setq dired-dwim-target t)
(setq isearch-lazy-count t)

(setq ring-bell-function 'ignore)

(scroll-bar-mode 0)
(tool-bar-mode 0)
(show-paren-mode 1)
(savehist-mode 1)
(menu-bar-mode 0)
(xterm-mouse-mode 1)

(setq custom-font-size 120)
(setq custom-font-family "JetBrains Mono NL")

(cond
 ((eq system-type 'darwin)
  (setq custom-font-size 160)
  (cond ((eq initial-window-system 'ns) (menu-bar-mode 1)))
  )
 ((eq system-type 'windows-nt)
  (setq custom-font-family "Consolas")
  (setq custom-font-size 130)
  (cond ((eq initial-window-system 'w32) (menu-bar-mode 1)))
  ))

(when (not (member custom-font-family (font-family-list)))
  (setq custom-font-family "monospace"))

(set-face-attribute 'default nil :font custom-font-family :height custom-font-size)

(setq-default show-trailing-whitespace t)
(add-hook 'term-mode-hook (lambda () (setq show-trailing-whitespace nil)))

(setf completion-styles '(basic flex)
      completion-auto-select 'second-tab
      completion-auto-help 'visible
      completions-sort 'historical
      completions-max-height 20
      completion-ignore-case t)

(setq dabbrev-case-fold-search t)
(setq dabbrev-case-replace nil) ;; the expansion is always copied verbatim
(setq completion-at-point-functions '(elisp-completion-at-point comint--complete-file-name-data)
      comint-completion-addsuffix nil)

(add-hook 'minibuffer-setup-hook
          (defun my-minibuffer-setup ()
            (set (make-local-variable 'face-remapping-alist)
                 '((default :height 1.1)))))


;; Load emacs Custom-settings
(load-file custom-file)

(global-set-key (kbd "C-,") 'duplicate-line)
(global-set-key (kbd "C-c ,") 'duplicate-line)
(global-set-key (kbd "C-.") 'comint-dynamic-complete-filename) ;; Alternative
(global-set-key (kbd "C-c w") 'whitespace-mode)

(require 'move-text) ;; move-text.el module under lisp-dir
(global-set-key (kbd "M-n") 'move-text-down)
(global-set-key (kbd "M-p") 'move-text-up)

;; LaTex viewer
(defun zathura-synctex-forward(pdf-file-name)
  (interactive "fEnter file name: ")
  (async-shell-command
   (format "zathura --synctex-forward %d:0:\"%s\" -x \"emacsclient +%%{line} %%{input}\" %s" (line-number-at-pos) (buffer-file-name) pdf-file-name)
   ))

;; c-mode
;; M-x c-set-style "whatever"
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "stroustrup")))

;; (add-hook 'c-mode-hook (lambda ()
;;                          (interactive)
;;                          (c-toggle-comment-style -1)))

(defvar package-contents-refreshed nil)

(defun ensure-installed (&rest packages)
  (dolist (package packages)
    (when (not (package-installed-p package))
      (when (not package-contents-refreshed)
        (setq package-contents-refreshed t)
        (package-refresh-contents))
      (package-install package))))

;; multiple cursors
(ensure-installed 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

;; yasnippet
(ensure-installed 'yasnippet)
(setq yas/triggers-in-field nil)
(yas-global-mode 1)
