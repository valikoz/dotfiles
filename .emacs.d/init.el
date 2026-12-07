(setq warning-suppress-log-types '((files missing-lexbind-cookie)))
(setq lisp-dir (expand-file-name "lisp" user-emacs-directory))

;; Keep emacs Custom-settings in separate file
(setq custom-file (expand-file-name "custom.el" lisp-dir))
(package-initialize)

;; Set up load path
(add-to-list 'load-path lisp-dir)
(add-to-list 'custom-theme-load-path lisp-dir)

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

(setq default-font-size 14)

(cond
 ((eq system-type 'darwin)
  (setq default-font-size 16)
  (cond ((eq initial-window-system 'ns) (menu-bar-mode 1)))
  (custom-set-variables '(backup-directory-alist '((".*" . "~/.emacs.d/backups/"))))
  )
  ((eq system-type 'windows-nt)
   (setq default-font-size 10)
   (cond ((eq initial-window-system 'w32) (menu-bar-mode 1)))
  ))

(add-to-list 'default-frame-alist
             `(font . ,(format "CascadiaCode %d" default-font-size)))

;; (set-face-attribute 'line-number nil :inherit '(shadow default))
;; (set-face-attribute 'line-number-current-line nil :inherit '(default) :slant 'normal)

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

;; TODO: check emacs version
(global-set-key (kbd "C-,") 'duplicate-line)
(global-set-key (kbd "C-c ,") 'duplicate-line)

(global-set-key (kbd "C-c w") 'whitespace-mode)

(require 'move-text) ;; move-text.el module under lisp-dir
(global-set-key (kbd "M-n") 'move-text-down)
(global-set-key (kbd "M-p") 'move-text-up)

(defun zathura-synctex-forward(pdf-file-name)
  (interactive "fEnter file name: ")
  (async-shell-command
   (format "zathura --synctex-forward %d:0:\"%s\" -x \"emacsclient +%%{line} %%{input}\" %s" (line-number-at-pos) (buffer-file-name) pdf-file-name)
   ))

;; (add-hook 'c-mode-hook (lambda () (c-toggle-comment-style -1)))
(add-hook 'c-mode-hook (lambda () (c-set-style "stroustrup")))

;; Load emacs Custom-settings
(load-file custom-file)

(defvar package-contents-refreshed nil)

(defun ensure-installed (&rest packages)
  (dolist (package packages)
    (when (not (package-installed-p package))
      (when (not package-contents-refreshed)
        (setq package-contents-refreshed t)
        (package-refresh-contents))
      (package-install package))))

(ensure-installed 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

(ensure-installed 'yasnippet)
(setq yas/triggers-in-field nil)
(yas-global-mode 1)

(ensure-installed 'company)
(define-key global-map (kbd "C-.") 'company-files)
(put 'upcase-region 'disabled nil)
