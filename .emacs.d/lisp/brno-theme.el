;;; brno-theme.el --- Custom face theme for Emacs

(deftheme brno)

(let ((brno-bg                "#1c1c1c")
      (brno-dark-charcoal     "#303030")
      (brno-forest-slate      "#374a44")
      (brno-graphite          "#3a3a3a")
      (brno-iron-gray         "#484848")
      (brno-charcoal-gray     "#585858")
      (brno-smoky-umber       "#5a4a45")
      (brno-shadow-gray       "#767676")
      (brno-burnt-terracotta  "#a03f2f")
      (brno-muted-terracotta  "#af5f5f")
      (brno-coral-red         "#d75f5f")
      (brno-wild-rose         "#d75f87")
      (brno-electric-magenta  "#ff00af")
      (brno-apricot-orange    "#ffaf5f")
      (brno-toasted-sand      "#af875f")
      (brno-golden-biscuit    "#d7af87")
      (brno-bright-leaf       "#5fd75f")
      (brno-sage-meadow       "#87af87")
      (brno-stormy-teal       "#5f8787")
      (brno-sea-glass         "#87afaf")
      (brno-dusty-ocean       "#5f87af")
      (brno-clearwater-blue   "#5fafd7")
      (brno-heather-mauve     "#af87af")
      (brno-orchid-bloom      "#d787d7")
      (brno-slate-gray        "#9e9e9e")
      (brno-fg                "#c7c7c7")
      (brno-soft-porcelain    "#eeeeee")
      )

  (custom-theme-set-variables
   'brno
   '(frame-brackground-mode (quote dark)))

  (custom-theme-set-faces
   'brno

   ;; Basic Coloring (or Uncategorized)
   `(default
     ((t (:background ,brno-bg
          :foreground ,brno-fg))))
   `(cursor
     ((t (:background ,brno-soft-porcelain
          :foreground ,brno-bg))))
   `(link ((t (:extend nil :background ,brno-iron-gray :underline t))))
   `(region ((t (:extend t :background ,brno-iron-gray))))
   `(rectangle-preview ((t (:inherit (region)))))
   `(underline ((t (:underline t))))
   `(fringe ((t (:foreground ,brno-charcoal-gray))))
   `(linum ((t (:foreground ,brno-charcoal-gray))))
   `(minibuffer-prompt ((t (:foreground ,brno-sea-glass))))
   `(success ((t (:foreground ,brno-bright-leaf))))
   `(warning ((t (:foreground ,brno-apricot-orange))))
   `(error ((t (:foreground ,brno-coral-red))))

   ;; Font Lock
   `(font-lock-builtin-face ((t (:foreground ,brno-heather-mauve))))
   `(font-lock-comment-face ((t (:foreground ,brno-shadow-gray))))
   `(font-lock-comment-delimiter-face ((t (:weight bold :foreground ,brno-shadow-gray))))
   `(font-lock-constant-face ((t (:foreground ,brno-golden-biscuit))))
   `(font-lock-doc-face ((t (:weight bold :foreground ,brno-shadow-gray))))
   `(font-lock-doc-markup-face ((t (:weight bold :foreground ,brno-soft-porcelain))))
   `(font-lock-doc-string-face ((t (:foreground ,brno-soft-porcelain))))
   `(font-lock-function-name-face ((t (:foreground ,brno-sea-glass))))
   `(font-lock-keyword-face ((t (:foreground ,brno-heather-mauve :bold t))))

   `(font-lock-preprocessor-face ((t (:foreground ,brno-toasted-sand))))
   `(font-lock-reference-face ((t (:foreground ,brno-toasted-sand))))
   `(font-lock-string-face ((t (:foreground ,brno-sage-meadow))))
   `(font-lock-type-face ((t (:foreground ,brno-dusty-ocean))))
   `(font-lock-variable-name-face ((t (:foreground ,brno-sea-glass))))
   `(font-lock-warning-face ((t (:weight bold :foreground ,brno-muted-terracotta))))

   ;; Flyspell
   `(flyspell-incorrect
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,brno-coral-red) :inherit unspecified))
      (t (:foreground ,brno-coral-red :weight bold :underline t))))
   `(flyspell-duplicate
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,brno-apricot-orange) :inherit unspecified))
      (t (:foreground ,brno-apricot-orange :weight bold :underline t))))

   ;; Whitespace
   `(whitespace-space ((t ,(list :background brno-bg
                                 :foreground brno-dark-charcoal))))
   `(whitespace-tab ((t ,(list :background brno-bg
                               :foreground brno-dark-charcoal))))
   `(whitespace-hspace ((t ,(list :background brno-bg
                                  :foreground brno-charcoal-gray))))
   `(whitespace-line ((t ,(list :background brno-charcoal-gray
                                :foreground brno-coral-red))))
   `(whitespace-newline ((t ,(list :background brno-bg
                                   :foreground brno-charcoal-gray))))
   `(whitespace-trailing ((t ,(list :background brno-coral-red
                                    :foreground brno-coral-red))))
   `(whitespace-empty ((t ,(list :background brno-coral-red
                                 :foreground brno-coral-red))))
   `(whitespace-indentation ((t ,(list :background brno-coral-red
                                       :foreground brno-coral-red))))
   `(whitespace-space-after-tab ((t ,(list :background brno-coral-red
                                           :foreground brno-coral-red))))
   `(whitespace-space-before-tab ((t ,(list :background brno-golden-biscuit
                                            :foreground brno-golden-biscuit))))

   ;; Show Paren
   `(show-paren-match ((t (:weight bold :foreground ,brno-electric-magenta))))
   `(show-paren-mismatch ((t (:background ,brno-muted-terracotta))))

   ;; Mode Line
   `(mode-line ((t ,(list :background brno-charcoal-gray
                          :foreground brno-fg))))
   `(mode-line-buffer-id ((t (:weight bold :foreground ,brno-fg))))
   `(mode-line-inactive ((t ,(list :background brno-iron-gray
                                   :foreground brno-shadow-gray))))

   ;; Search
   ;; `(isearch ((t (:background ,brno-electric-magenta :foreground ,brno-bg))))
   `(isearch ((t (:inverse-video t))))
   `(isearch-fail ((t (:background ,brno-burnt-terracotta))))
   `(isearch-lazy-highlight-face
     ((t (:underline t
          :weight bold
          :background ,brno-smoky-umber))))

   ;; Dired
   `(dired-directory
     ((t (:weight bold
          :foreground ,brno-sea-glass))))

   ;; Compilation
   ;; `(compilation-info ((t ,(list :foreground :inherit 'unspecified))))
   ;; `(compilation-warning ((t ,(list :foreground 'unspecified :bold t :inherit 'unspecified))))
   ;; `(compilation-error ((t (:foreground 'unspecified))))

   `(compilation-mode-line-fail ((t ,(list :foreground brno-burnt-terracotta
                                           :weight 'bold
                                           :inherit 'unspecified))))
   `(compilation-mode-line-exit ((t ,(list :foreground brno-bright-leaf
                                           :weight 'bold
                                           :inherit 'unspecified))))
   ))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'brno)

;; Local Variables:
;; no-byte-compile: t
;; End:
