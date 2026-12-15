;;; brno-theme.el --- Custom face theme for Emacs

(deftheme brno)

(let ((brno-palette-bg                "#1c1c1c")
      (brno-palette-dark-charcoal     "#303030")
      (brno-palette-forest-slate      "#374a44")
      (brno-palette-graphite          "#3a3a3a")
      (brno-palette-iron-gray         "#484848")
      (brno-palette-charcoal-gray     "#585858")
      (brno-palette-smoky-umber       "#5a4a45")
      (brno-palette-shadow-gray       "#767676")
      (brno-palette-burnt-terracotta  "#a03f2f")
      (brno-palette-muted-terracotta  "#af5f5f")
      (brno-palette-coral-red         "#d75f5f")
      (brno-palette-wild-rose         "#d75f87")
      (brno-palette-electric-magenta  "#ff00af")
      (brno-palette-apricot-orange    "#ffaf5f")
      (brno-palette-toasted-sand      "#af875f")
      (brno-palette-golden-biscuit    "#d7af87")
      (brno-palette-bright-leaf       "#5fd75f")
      (brno-palette-sage-meadow       "#87af87")
      (brno-palette-stormy-teal       "#5f8787")
      (brno-palette-sea-glass         "#87afaf")
      (brno-palette-dusty-ocean       "#5f87af")
      (brno-palette-clearwater-blue   "#5fafd7")
      (brno-palette-heather-mauve     "#af87af")
      (brno-palette-orchid-bloom      "#d787d7")
      (brno-palette-slate-gray        "#9e9e9e")
      (brno-palette-fg                "#c7c7c7")
      (brno-palette-soft-porcelain    "#eeeeee")
      )

  (custom-theme-set-variables
   'brno
   '(frame-brackground-mode (quote dark)))

  (custom-theme-set-faces
   'brno

   ;; Basic Coloring (or Uncategorized)
   `(default
     ((t (:background ,brno-palette-bg
          :foreground ,brno-palette-fg))))
   `(cursor
     ((t (:background ,brno-palette-soft-porcelain
          :foreground ,brno-palette-bg))))
   `(link ((t (:extend nil :background ,brno-palette-iron-gray :underline t))))
   `(region ((t (:extend t :background ,brno-palette-iron-gray))))
   `(rectangle-preview ((t (:inherit (region)))))
   ;; (set-face-attribute 'line-number nil :inherit '(shadow default))
   ;; (set-face-attribute 'line-number-current-line nil :inherit '(default) :slant 'normal)
   `(underline ((t (:underline t))))
   `(fringe ((t (:foreground ,brno-palette-charcoal-gray))))
   `(linum ((t (:foreground ,brno-palette-charcoal-gray))))
   `(minibuffer-prompt ((t (:foreground ,brno-palette-sea-glass))))
   `(success ((t (:foreground ,brno-palette-bright-leaf))))
   `(warning ((t (:foreground ,brno-palette-apricot-orange))))
   `(error ((t (:foreground ,brno-palette-coral-red))))

   ;; Font Lock
   `(font-lock-builtin-face ((t (:foreground ,brno-palette-heather-mauve))))
   `(font-lock-comment-face ((t (:foreground ,brno-palette-shadow-gray))))
   `(font-lock-comment-delimiter-face ((t (:weight bold :foreground ,brno-palette-shadow-gray))))
   `(font-lock-constant-face ((t (:foreground ,brno-palette-golden-biscuit))))
   `(font-lock-doc-face ((t (:weight bold :foreground ,brno-palette-shadow-gray))))
   `(font-lock-doc-markup-face ((t (:weight bold :foreground ,brno-palette-soft-porcelain))))
   `(font-lock-doc-string-face ((t (:foreground ,brno-palette-soft-porcelain))))
   `(font-lock-function-name-face ((t (:foreground ,brno-palette-stormy-teal))))
   `(font-lock-keyword-face ((t (:foreground ,brno-palette-heather-mauve :bold t))))

   `(font-lock-preprocessor-face ((t (:foreground ,brno-palette-toasted-sand))))
   `(font-lock-reference-face ((t (:foreground ,brno-palette-toasted-sand))))
   `(font-lock-string-face ((t (:foreground ,brno-palette-sage-meadow))))
   `(font-lock-type-face ((t (:foreground ,brno-palette-dusty-ocean))))
   `(font-lock-variable-name-face ((t (:foreground ,brno-palette-sea-glass))))
   `(font-lock-warning-face ((t (:weight bold :foreground ,brno-palette-muted-terracotta))))

   ;; Flyspell
   `(flyspell-incorrect
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,brno-palette-coral-red) :inherit unspecified))
      (t (:foreground ,brno-palette-coral-red :weight bold :underline t))))
   `(flyspell-duplicate
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,brno-palette-apricot-orange) :inherit unspecified))
      (t (:foreground ,brno-palette-apricot-orange :weight bold :underline t))))

   ;; Whitespace
   `(whitespace-space ((t ,(list :background brno-palette-bg
                                 :foreground brno-palette-dark-charcoal))))
   `(whitespace-tab ((t ,(list :background brno-palette-bg
                               :foreground brno-palette-dark-charcoal))))
   `(whitespace-hspace ((t ,(list :background brno-palette-bg
                                  :foreground brno-palette-charcoal-gray))))
   `(whitespace-line ((t ,(list :background brno-palette-charcoal-gray
                                :foreground brno-palette-coral-red))))
   `(whitespace-newline ((t ,(list :background brno-palette-bg
                                   :foreground brno-palette-charcoal-gray))))
   `(whitespace-trailing ((t ,(list :background brno-palette-coral-red
                                    :foreground brno-palette-coral-red))))
   `(whitespace-empty ((t ,(list :background brno-palette-coral-red
                                 :foreground brno-palette-coral-red))))
   `(whitespace-indentation ((t ,(list :background brno-palette-coral-red
                                       :foreground brno-palette-coral-red))))
   `(whitespace-space-after-tab ((t ,(list :background brno-palette-coral-red
                                           :foreground brno-palette-coral-red))))
   `(whitespace-space-before-tab ((t ,(list :background brno-palette-golden-biscuit
                                            :foreground brno-palette-golden-biscuit))))

   ;; Show Paren
   `(show-paren-match ((t (:weight bold :foreground ,brno-palette-electric-magenta))))
   `(show-paren-mismatch ((t (:background ,brno-palette-muted-terracotta))))

   ;; Mode Line
   `(mode-line ((t ,(list :background brno-palette-charcoal-gray
                          :foreground brno-palette-fg))))
   `(mode-line-buffer-id ((t (:weight bold :foreground ,brno-palette-fg))))
   `(mode-line-inactive ((t ,(list :background brno-palette-iron-gray
                                   :foreground brno-palette-shadow-gray))))

   ;; Search
   ;; `(isearch ((t (:background ,brno-palette-electric-magenta :foreground ,brno-palette-bg))))
   `(isearch ((t (:inverse-video t))))
   `(isearch-fail ((t (:background ,brno-palette-burnt-terracotta))))
   `(isearch-lazy-highlight-face
     ((t (:underline t
          :weight bold
          :background ,brno-palette-smoky-umber))))

   ;; Dired
   `(dired-directory
     ((t (:weight bold
          :foreground ,brno-palette-sea-glass))))

   ;; Compilation
   ;; `(compilation-info ((t ,(list :foreground :inherit 'unspecified))))
   ;; `(compilation-warning ((t ,(list :foreground 'unspecified :bold t :inherit 'unspecified))))
   ;; `(compilation-error ((t (:foreground 'unspecified))))

   `(compilation-mode-line-fail ((t ,(list :foreground brno-palette-burnt-terracotta
                                           :weight 'bold
                                           :inherit 'unspecified))))
   `(compilation-mode-line-exit ((t ,(list :foreground brno-palette-bright-leaf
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
