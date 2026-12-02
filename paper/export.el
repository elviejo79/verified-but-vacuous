;; Export paper/agarciafdz_paper_1_specification_tampering.org to PDF with the Org exporter.
;; From the root of the repository:
;;   /snap/bin/emacs --batch --load ~/.emacs.d/init.el --load paper/export.el
;; To export another Org file, give its path as the last argument.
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
         (format "\\includegraphics[width=\\linewidth,height=.85\\textheight,keepaspectratio]{%s}" png))))
     text t t)))

(defun paper/table-in-page (text backend _info)
  "Make a table of TEXT smaller when it is wider than the page."
  (when (org-export-derived-backend-p backend 'latex)
    (replace-regexp-in-string
     "\\\\end{tabular}" "\\end{tabular}\\end{adjustbox}"
     (replace-regexp-in-string "\\\\begin{tabular}" "\\begin{adjustbox}{max width=\\linewidth}\\begin{tabular}" text t t)
     t t)))

(defvar paper/diagram-captions nil "Pairs of the name and the caption of each mermaid block.")

(defun paper/read-diagram-captions (_backend)
  "Record the caption of each named mermaid block, before the blocks run and leave only their images."
  (setq paper/diagram-captions nil)
  (save-excursion
    (goto-char (point-min))
    (let ((case-fold-search t))
      (while (re-search-forward "^#\\+caption: \\(.*\\)\n#\\+name: \\(.*\\)\n#\\+begin_src mermaid" nil t)
        (push (cons (match-string 2) (match-string 1)) paper/diagram-captions)))))

(defun paper/caption-diagrams (_backend)
  "Give the image of each mermaid block the caption of the block, so that it is a numbered figure."
  (let ((case-fold-search t))
    (dolist (pair paper/diagram-captions)
      (save-excursion
        (goto-char (point-min))
        (when (re-search-forward (format "^#\\+results: %s$" (regexp-quote (car pair))) nil t)
          (beginning-of-line)
          (insert "#+CAPTION: " (cdr pair) "\n"))))))

(add-hook 'org-export-before-processing-functions #'paper/read-diagram-captions)
(add-hook 'org-export-before-parsing-functions #'paper/caption-diagrams)
(add-to-list 'org-export-filter-final-output-functions #'paper/svg-as-png)
(add-to-list 'org-export-filter-table-functions #'paper/table-in-page)
(add-to-list 'org-latex-packages-alist '("" "adjustbox"))
;; The listings package numbers the code listings, and gives the list of listings for "#+TOC: listings".
(add-to-list 'org-latex-packages-alist '("" "listings"))
(setq org-latex-src-block-backend 'listings
      org-latex-listings-options '(("basicstyle" "\\small\\ttfamily") ("columns" "fullflexible") ("breaklines" "true")
                                   ("captionpos" "b") ("frame" "single")))
;; cleveref writes "Section", "Table", "Figure" or "Appendix" before the number of a bare link.
(setq org-latex-reference-command "\\cref{%s}")
(setq org-confirm-babel-evaluate nil
      ;; three passes: the lists at the start move the pages, so the page numbers need one more pass
      org-latex-pdf-process ;; %latex is pdflatex, or the engine that the file names in #+LATEX_COMPILER
      '("%latex -interaction=nonstopmode -output-directory=%o %f"
                              "%latex -interaction=nonstopmode -output-directory=%o %f"
                              "%latex -interaction=nonstopmode -output-directory=%o %f"))
(find-file (or (pop command-line-args-left) "paper/agarciafdz_paper_1_specification_tampering.org"))
(message "PDF: %s" (org-latex-export-to-pdf))
