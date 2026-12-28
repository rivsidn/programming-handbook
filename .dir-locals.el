((nil . ((eval . (let ((root (locate-dominating-file
                             default-directory ".programming-handbook-annotations.el")))
                   (when root
                     (unless (featurep 'programming-handbook-annotations)
                       (load (expand-file-name ".programming-handbook-annotations.el" root)
                             nil t))
                     (programming-handbook-annotations-setup root)))))))
