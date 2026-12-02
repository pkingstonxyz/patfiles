;;;;;;;;;;;;;;;;;;;;;
;; Package management
;;;;;;;;;;;;;;;;;;;;;
(require 'package)
(add-to-list 'package-archives
             '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)

;;;;;;;;;;;;;;;;;;;;;
;; Core UI and themes
;;;;;;;;;;;;;;;;;;;;;
(setq inhibit-startup-screen t)
(setq initial-scratch-message (concat "\
;; Welcome to emacs. Right now it's: " (current-time-string)))
(add-hook 'emacs-startup-hook
		  (lambda ()
			(find-file "~/.config/emacs/main.org")))

;; Fonts
(add-to-list 'default-frame-alist
       '(font . "Fira Code-13"))

;; Theme
(use-package gruvbox-theme
             :ensure t
             :config
             (load-theme 'gruvbox-dark-medium t))

;; Accelerated Smooth scroll
(use-package ultra-scroll
  :ensure t
  :vc (:url "https://github.com/jdtsmith/ultra-scroll") ; if desired (emacs>=v30)
  :init
  (setq scroll-conservatively 3 ; or whatever value you prefer, since v0.4
        scroll-margin 0)        ; important: scroll-margin>0 not yet supported
  :config
  (ultra-scroll-mode 1))

;;;;;;;;;;;;;;;;;;
;; Editor behavior
;;;;;;;;;;;;;;;;;;
(global-display-line-numbers-mode)
(setq-default tab-width 4)

;; Meow (modal editing)
(use-package meow
  :ensure t
  :config
  (defun meow-setup ()
     (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
	 (setq meow-use-clipboard t)
     (meow-motion-overwrite-define-key
      '("j" . meow-next)
      '("k" . meow-prev)
      '("<escape>" . ignore))
     (meow-leader-define-key
      ;; Use SPC (0-9) for digit arguments.
      '("1" . meow-digit-argument)
      '("2" . meow-digit-argument)
      '("3" . meow-digit-argument)
      '("4" . meow-digit-argument)
      '("5" . meow-digit-argument)
      '("6" . meow-digit-argument)
      '("7" . meow-digit-argument)
      '("8" . meow-digit-argument)
      '("9" . meow-digit-argument)
      '("0" . meow-digit-argument)
      '("/" . meow-keypad-describe-key)
      '("?" . meow-cheatsheet))
     (meow-normal-define-key
      '("0" . meow-expand-0)
      '("9" . meow-expand-9)
      '("8" . meow-expand-8)
      '("7" . meow-expand-7)
      '("6" . meow-expand-6)
      '("5" . meow-expand-5)
      '("4" . meow-expand-4)
      '("3" . meow-expand-3)
      '("2" . meow-expand-2)
      '("1" . meow-expand-1)
      '("-" . negative-argument)
      '(";" . meow-reverse)
      '("," . meow-inner-of-thing)
      '("." . meow-bounds-of-thing)
      '("[" . meow-beginning-of-thing)
      '("]" . meow-end-of-thing)
      '("a" . meow-append)
      '("A" . meow-open-below)
      '("b" . meow-back-word)
      '("B" . meow-back-symbol)
      '("c" . meow-change)
      '("d" . meow-delete)
      '("D" . meow-backward-delete)
      '("e" . meow-next-word)
      '("E" . meow-next-symbol)
      '("f" . meow-find)
      '("g" . meow-cancel-selection)
      '("G" . meow-grab)
      '("h" . meow-left)
      '("H" . meow-left-expand)
      '("i" . meow-insert)
      '("I" . meow-open-above)
      '("j" . meow-next)
      '("J" . meow-next-expand)
      '("k" . meow-prev)
      '("K" . meow-prev-expand)
      '("l" . meow-right)
      '("L" . meow-right-expand)
      '("m" . meow-join)
      '("n" . meow-search)
      '("o" . meow-block)
      '("O" . meow-to-block)
      '("p" . meow-yank)
      '("q" . meow-quit)
      '("Q" . meow-goto-line)
      '("r" . meow-replace)
      '("R" . meow-swap-grab)
      '("s" . meow-kill)
      '("t" . meow-till)
      '("u" . meow-undo)
      '("U" . meow-undo-in-selection)
      '("v" . meow-visit)
      '("w" . meow-mark-word)
      '("W" . meow-mark-symbol)
      '("x" . meow-line)
      '("X" . meow-goto-line)
      '("y" . meow-save)
      '("Y" . meow-sync-grab)
      '("z" . meow-pop-selection)
      '("'" . repeat)
      '("<escape>" . ignore)))
  (meow-setup)
  (meow-global-mode 1)
  ;; Force eat-mode to always start in insert (passthrough) mode
  (add-to-list 'meow-mode-state-list '(eat-mode . insert)))
(use-package meow-tree-sitter
  :ensure t
  :config
  (meow-tree-sitter-register-defaults))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Minibuffer and completions
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package consult
  :ensure t
  :bind (("C-s" . consult-line) ; Search current buffer
         ("M-g g" . consult-ripgrep))) ; Live grep across the project (Requires ripgrep installed on your system!)

;;;;;;;;;;;
;; Org mode
;;;;;;;;;;;
(use-package org
  :ensure nil
  :custom
  ;; :custom safely sets these before Org boots, avoiding the regex crash
  (org-todo-keywords '((sequence "TODO" "IN-PROGRESS" "|" "DONE")))
  (org-todo-keyword-faces '(("IN-PROGRESS" . (:foreground "#d3869b" :weight bold))))
  (org-tags-column 0) ; make the tags align correctly
  (org-agenda-files '("~/.config/patfiles/emacs-private/.config/emacs/main.org"))
  (org-hide-leading-stars t) ; hide emphasis markers
  (org-superstar-headline-bullets-list '("•"))
  (org-hide-emphasis-markers t)
  (org-pretty-entities t) ;pretty replacements for stuff like lambda and arrows
  (org-use-sub-superscripts '{}) ;subscripts gotta be in {}s
  (org-display-inline-images t)
  (org-refile-targets '((nil :maxlevel . 1)))
  (org-src-fontify-natively t) ;syntax highlighting in babel stuffs
  (org-src-tab-acts-natively t) ;make the python tabs not suck
  (org-edit-src-content-indentation 0) 
  :config
  (add-hook 'org-mode-hook 'visual-line-mode))

;; Make org agenda avail by C-c a
(global-set-key (kbd "C-c a") 'org-agenda)

;; Babel setup
(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (python . t)
   (shell . t)))
;; Open main.org file
(global-set-key (kbd "C-c m") (lambda () (interactive) (switch-to-buffer "main.org")))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Development and programming
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(use-package envrc
  :ensure t
  :hook (after-init . envrc-global-mode))

;; Source control
(use-package transient-cycles
  :ensure t)
(use-package magit
  :ensure t)
(global-set-key (kbd "C-x M-m") 'magit)

(use-package diff-hl
  :ensure t
  :init
  (global-diff-hl-mode)
  :config
  (diff-hl-flydiff-mode 1))

(use-package consult-gh
  :ensure t
  :after consult)
(global-set-key (kbd "C-c c p") 'consult-gh-pr-list)
(global-set-key (kbd "C-c c i") 'consult-gh-issue-list)

;; Debugging
(use-package dape
  :ensure t
  :config
  (setq dape-request-timeout 120)
  (add-to-list 'dape-configs
    '(ansible-module
      modes (python-mode python-ts-mode)
      command "~/Projects/ansible/bin/debug-adapter.sh"
      command-args ()
      :request "attach"
      :type "python"
      :listen (:host "127.0.0.1" :port 5678)
      :justMyCode nil
      :showReturnValue t)
    `(debugpy
      modes (python-mode python-ts-mode)
      command "python3"
      command-args ("-m" "debugpy.adapter")
      :type "executable"
      :request "launch"
      :cwd dape-cwd-fn
      :program dape-find-file-buffer-default))
  (defun my/dape-ansible ()
    "Start ansible module debug listener"
    (interactive)
    (dape (alist-get 'ansible-module dape-configs)))
  (global-set-key (kbd "C-c d a") #'my/dape-ansible))

;; Terminal
(use-package eat
  :ensure t
  :hook ((eshell-load . eat-eshell-mode)
         (eshell-load . eat-eshell-visual-command-mode)))

;; Project settings
(use-package project
  :ensure nil  ; Built into Emacs, no need to download from MELPA
  :bind (:map project-prefix-map
              ("t" . project-eshell)
              ("m" . magit-project-status))
  :config
  ;; Replace "e" binding for Eshell with "t"
  (setq project-switch-commands
        (assq-delete-all 'project-eshell project-switch-commands))

  ;; 2. Add Eat and Magit to the dispatch menu
  ;; Format is: (COMMAND "Label" "Key")
  (add-to-list 'project-switch-commands '(eat-project "Eshell" "t"))
  (add-to-list 'project-switch-commands '(magit-project-status "Magit" "m")))

;; Language servers
(use-package eglot
  :ensure nil ;; Built-in, no download needed
  :hook ((python-ts-mode) . eglot-ensure))

;; Syntax highlighting
(use-package treesit-auto
  :ensure t
  :config
  (setq treesit-auto-langs (delete 'elisp treesit-auto-langs))  ; Defend elisp
(add-hook 'python-ts-mode-hook
          (lambda ()
            (setq mode-name "Python-TS")))
  (global-treesit-auto-mode))  ; make it display as Python-TS

;; Use yaml-mode not yaml-ts-mode (it sucks)
(use-package yaml-mode
  :ensure t
  :mode ("\\.yaml\\'" "\\.yml\\'"))

;; C settings
(defun my-c-tab-settings ()
  "Force literal tabs with a width of 4."
  (setq indent-tabs-mode t)
  (setq tab-width 4)
  (setq c-basic-offset 4)
  (setq c-ts-mode-indent-offset 4)) ; Covers Tree-Sitter C/C++ modes
;; Apply to classic C/C++ modes
(add-hook 'c-mode-common-hook #'my-c-tab-settings)
;; Apply to modern Tree-Sitter C/C++ modes
(add-hook 'c-ts-mode-hook #'my-c-tab-settings)
(add-hook 'c++-ts-mode-hook #'my-c-tab-settings)

;; Clojure/lisp
(use-package paredit
  :ensure t)
(use-package parinfer-rust-mode
  :hook (clojure-mode
         clojurescript-mode)
  :ensure t)
(use-package cider
  :ensure t)

;; Auto close double quotes "
(electric-pair-mode 1)

;; Ligatures
(use-package ligature
  :vc (:url "https://github.com/mickeynp/ligature.el" :rev "6ac1634612dbd42f7eb81ecaf022bd239aabb954")
  :config   ;; Enable the "www" ligature in every possible major mode
  (ligature-set-ligatures 't '("www"))
  ;; Enable traditional ligature support in eww-mode, if the
  ;; `variable-pitch' face supports it
  (ligature-set-ligatures 'eww-mode '("ff" "fi" "ffi"))
  ;; Enable all Cascadia Code ligatures in programming modes
  (ligature-set-ligatures 'prog-mode '("|||>" "<|||" "<==>" "<!--" "####" "~~>" "***" "||=" "||>"
                                       ":::" "::=" "=:=" "===" "==>" "=!=" "=>>" "=<<" "=/=" "!=="
                                       "!!." ">=>" ">>=" ">>>" ">>-" ">->" "->>" "-->" "---" "-<<"
                                       "<~~" "<~>" "<*>" "<||" "<|>" "<$>" "<==" "<=>" "<=<" "<->"
                                       "<--" "<-<" "<<=" "<<-" "<<<" "<+>" "</>" "###" "#_(" "..<"
                                       "..." "+++" "/==" "///" "_|_" "www" "&&" "^=" "~~" "~@" "~="
                                       "~>" "~-" "**" "*>" "*/" "||" "|}" "|]" "|=" "|>" "|-" "{|"
                                       "[|" "]#" "::" ":=" ":>" ":<" "$>" "==" "=>" "!=" "!!" ">:"
                                       ">=" ">>" ">-" "-~" "-|" "->" "--" "-<" "<~" "<*" "<|" "<:"
                                       "<$" "<=" "<>" "<-" "<<" "<+" "</" "#{" "#[" "#:" "#=" "#!"
                                       "##" "#(" "#?" "#_" "%%" ".=" ".-" ".." ".?" "+>" "++" "?:"
                                       "?=" "?." "??" ";;" "/*" "/=" "/>" "//" "__" "~~" "(*" "*)"
                                       "\\\\" "://"))
  ;; Enables ligature checks globally in all buffers. You can also do it
  ;; per mode with `ligature-mode'.
  (global-ligature-mode t))


;;;;;;;;;;;;;;;;;;;;;;;;;;
;; AI stuff (mostly gptel)
;;;;;;;;;;;;;;;;;;;;;;;;;;

  (use-package gptel
    :ensure t
    :config
    (setq gptel-default-mode 'org-mode)
    (pcase (system-name)
      ("sol"
       ;; block default OpenAI backend from appearing on sol
       (setq gptel--known-backends nil)
       (gptel-make-ollama "Ollama"
         :host "localhost:11434"
         :stream t
         :models '(qwen3.5-9b-128k:latest
                   inkling-128k:latest))
       (setq gptel-model 'Ternary-Bonsai-2.5-27B-Uncensored-Q2_0-mtp
             gptel-backend
             (gptel-make-openai "llama-cpp"
               :host "127.0.0.1:9931"
               :protocol "http"
               :endpoint "/v1/chat/completions"
               :stream t
               :key nil
               :models '(Ternary-Bonsai-2.5-27B-Uncensored-Q2_0-mtp))))

      ((pred (string-prefix-p "pkingsto-thinkpadp1gen7"))
       ;; Everything routes through the EnMaaS gateway. One auth-source line
       ;; serves all three backends since they share a host:
       ;;   machine api.enmaas.devshift.net login apikey password <key>
       (setq gptel--known-backends nil)

       ;; Hosted open-weight models. Free, exempt from the frontier budget.
       ;; Pinned locally because /v1/models is advisory and may omit them.
       (gptel-make-openai "EnMaaS-Hosted"
         :host "api.enmaas.devshift.net"
         :endpoint "/v1/chat/completions"      ; OpenAI dialect, Bearer auth
         :key #'gptel-api-key-from-auth-source
         :stream t
         :models
         '((rits/zai-org/glm-5-3
            :description "GLM 5.3 — text-only, good default for engineering work"
            :capabilities (tool-use json)
            :context-window 1048576)
           (rits/deepseek-ai/DeepSeek-V4.1-Flash-1017
            :description "DeepSeek V4.1 Flash — reasoning, vision"
            :capabilities (media tool-use json reasoning)
            :mime-types ("image/jpeg" "image/png" "image/webp" "image/gif")
            :context-window 1048576
            :request-params (:max_tokens 131072))
           (rits/meta-models/Muse-Spark-Open-816B-A42B-NVFP4
            :description "Muse Spark Open — reasoning, vision, tool calling"
            :capabilities (media tool-use json reasoning)
            :mime-types ("image/jpeg" "image/png" "image/webp" "image/gif")
            :context-window 1048576
            :request-params (:max_tokens 131072))))

       ;; OpenAI catalog. Confirm IDs against /v1/models before trusting them.
       (gptel-make-openai "EnMaaS-OpenAI"
         :host "api.enmaas.devshift.net"
         :endpoint "/v1/chat/completions"
         :key #'gptel-api-key-from-auth-source
         :stream t
         :models '(gpt-5.1 gpt-5.1-mini))

       ;; Anthropic catalog. gptel-make-anthropic already sends x-api-key plus
       ;; anthropic-version: 2023-06-01, which is exactly what /v1/messages wants.
       (setq gptel-model 'claude-sonnet-5-5
             gptel-backend
             (gptel-make-anthropic "EnMaaS-Claude"
               :host "api.enmaas.devshift.net"
               :endpoint "/v1/messages"
               :key #'gptel-api-key-from-auth-source
               :stream t
               :models '(claude-opus-5-5
                         claude-sonnet-5-5
                         claude-haiku-5-5)))

       ;; Reasoning models emit thinking blocks; fold them into a drawer.
       (setq gptel-include-reasoning 'ignore))))
;
;(use-package gptel
;  :ensure t
;  :config
;  (setq gptel-default-mode 'org-mode)
;  (pcase (system-name)
;	("sol"
;	 ;; block default OpenAI backend from appearing on sol
;	 (setq gptel--known-backends nil)
;     (gptel-make-ollama "Ollama"
;       :host "localhost:11434"
;       :stream t
;       :models '(qwen3.5-9b-128k:latest
;                 inkling-128k:latest))
;	 (setq gptel-model 'Ternary-Bonsai-2.5-27B-Uncensored-Q2_0-mtp
;           gptel-backend
;           (gptel-make-openai "llama-cpp"
;             :host "127.0.0.1:9931"
;             :protocol "http"
;             :endpoint "/v1/chat/completions"
;             :stream t
;             :key nil
;             :models '(Ternary-Bonsai-2.5-27B-Uncensored-Q2_0-mtp))))
;	((pred (string-prefix-p "pkingsto-thinkpadp1gen7"))
;	 ;; Do nothing by default because I'm using openAI
;	 (setq gptell--known-backends nil
;		   gptel-model 'gemini-2.5-pro
;		   gptel-backend
;		   (gptel-make-gemini "Gemini"
;			 :key #'gptel-api-key-from-auth-source
;			 :stream t)))))
;
;(use-package gptel
;  :ensure t
;  :config
;  (setq
;   gptel-model 'qwen3.5-9b-128k:latest
;   gptel-backend
;   (gptel-make-ollama "Ollama"
;     :host "localhost:11434"               ;Where it's running
;     :stream t                             ;Stream responses
;     :models '(qwen3.5-9b-128k:latest      ;List of models
;               inkling-128k:latest))
;   gptel-default-mode 'org-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Auto-generated, don't touch
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("836b0bc16dbd2aed387e552edabd4d67d227961efa3af412da387eb3e010d76b"
	 "5a0ddbd75929d24f5ef34944d78789c6c3421aa943c15218bac791c199fc897d"
	 default))
 '(menu-bar-mode nil)
 '(package-selected-packages
   '(cider consult dape diff-hl eat envrc gnu-elpa-keyring-update gptel
		   gruvbox-theme ligature magit magit-gh
		   magit-ght meow meow-tree-sitter orderless paredit
		   transient-cycles treesit-auto ultra-scroll vertico
		   yaml-mode))
 '(package-vc-selected-packages
   '((ultra-scroll :url "https://github.com/jdtsmith/ultra-scroll")
	 (ligature :url "https://github.com/mickeynp/ligature.el")))
 '(scroll-bar-mode nil)
 '(tool-bar-mode nil)
 '(vc-follow-symlinks nil))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-document-title ((t (:foreground "#fe8019" :height 1.8 :weight bold))))
 '(org-level-1 ((t (:inherit outline-1 :height 1.4 :weight bold))))
 '(org-level-2 ((t (:inherit outline-2 :height 1.25 :weight bold))))
 '(org-level-3 ((t (:inherit outline-3 :height 1.15 :weight semi-bold))))
 '(org-level-4 ((t (:inherit outline-4 :height 1.05 :weight semi-bold)))))
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 

