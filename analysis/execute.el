;; Run every block of analysis/analysis.org and save the document with its results.
;; From the root of the repository:  emacs --batch --load analysis/execute.el
(require 'org)
(require 'ob-python)
(setq org-confirm-babel-evaluate nil
      org-babel-python-command "python3"
      python-indent-guess-indent-offset-verbose nil)
(find-file "analysis/analysis.org")
(org-babel-execute-buffer)
(save-buffer)
