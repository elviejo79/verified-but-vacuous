;; Export paper/paper_for_llm_validator.org to PDF with the Org exporter.
;; From the root of the repository:
;;   emacs --batch --load ~/.emacs.d/init.el --load paper/export.el
;; It needs pdflatex and google-chrome. The blocks of the paper run again, so it also needs apptainer_imgs/eiffel.sif.
(require 'ox-latex)
(require 'oc-csl)

(defun paper/svg-as-png (text backend _info)
  "Replace each SVG image of TEXT by a PNG that headless Chrome draws.
Inkscape and rsvg-convert do not read the CSS variables of the diagrams, and draw black boxes."
  (when (org-export-derived-backend-p backend 'latex)
    (replace-regexp-in-string
     "\\\\includesvg\\(?:\\[[^]]*\\]\\)?{\\([^}]+\\)}"
     (lambda (match)
       (save-match-data (let* ((svg (expand-file-name (concat (match-string 1 match) ".svg")))
              (png (concat (file-name-sans-extension svg) ".png"))
              (size (with-temp-buffer
                      (insert-file-contents svg nil 0 2000)
                      (re-search-forward "width=\"\\([0-9]+\\)[^\"]*\" height=\"\\([0-9]+\\)")
                      ;; ponytail: 100 more pixels of height, because headless Chrome draws less than the window size
                      (format "%s,%d" (match-string 1) (+ 100 (string-to-number (match-string 2)))))))
         (call-process "google-chrome" nil nil nil "--headless" "--no-sandbox" "--disable-gpu" "--hide-scrollbars"
                       "--force-device-scale-factor=2" (concat "--window-size=" size)
                       (concat "--screenshot=" png) (concat "file://" svg))
         (format "\\includegraphics[width=\\linewidth,height=.92\\textheight,keepaspectratio]{%s}" png))))
     text t t)))

(defun paper/table-in-page (text backend _info)
  "Make a table of TEXT smaller when it is wider than the page."
  (when (org-export-derived-backend-p backend 'latex)
    (replace-regexp-in-string
     "\\\\end{tabular}" "\\end{tabular}\\end{adjustbox}"
     (replace-regexp-in-string "\\\\begin{tabular}" "\\begin{adjustbox}{max width=\\linewidth}\\begin{tabular}" text t t)
     t t)))

(add-to-list 'org-export-filter-final-output-functions #'paper/svg-as-png)
(add-to-list 'org-export-filter-table-functions #'paper/table-in-page)
(add-to-list 'org-latex-packages-alist '("" "adjustbox"))
(setq org-confirm-babel-evaluate nil
      org-latex-pdf-process '("pdflatex -interaction=nonstopmode -output-directory=%o %f"
                              "pdflatex -interaction=nonstopmode -output-directory=%o %f"))
(find-file "paper/paper_for_llm_validator.org")
(message "PDF: %s" (org-latex-export-to-pdf))
