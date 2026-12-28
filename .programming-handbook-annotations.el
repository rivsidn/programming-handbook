;;; .programming-handbook-annotations.el --- Chapter annotation databases -*- lexical-binding: t; -*-

(defvar annotate-file)
(defvar annotate-file-buffer-local)
(declare-function annotate-mode "annotate" (&optional arg))

(defvar-local programming-handbook-annotations-directory nil
  "Directory of the chapter associated with this buffer's annotation database.")

(defun programming-handbook-annotations-read (read-database file)
  "Read FILE with READ-DATABASE and resolve chapter-relative record paths."
  (let ((records (funcall read-database file))
        (chapter programming-handbook-annotations-directory))
    (if (and chapter (equal (expand-file-name file) annotate-file))
        (mapcar (lambda (record)
                  (cons (abbreviate-file-name (expand-file-name (car record) chapter))
                        (cdr record)))
                records)
      records)))

(defun programming-handbook-annotations-write (write-database records &rest args)
  "Write RECORDS with WRITE-DATABASE, storing paths relative to their chapter."
  (let ((chapter programming-handbook-annotations-directory))
    (when (and chapter (equal annotate-file (expand-file-name ".annotations/notes" chapter)))
      (setq records
            (mapcar (lambda (record)
                      (cons (file-relative-name (car record) chapter) (cdr record)))
                    records)))
    (apply write-database records args)))

(with-eval-after-load 'annotate
  (advice-add 'annotate--deserialize-database-file :around #'programming-handbook-annotations-read)
  (advice-add 'annotate-dump-annotation-data :around #'programming-handbook-annotations-write))

(defun programming-handbook-annotations-setup (root)
  "Select the annotation database for the current chapter under ROOT."
  (when buffer-file-name
    (let* ((relative (file-relative-name buffer-file-name root))
           (first-directory (file-name-directory relative))
           (chapter (and first-directory
                         (expand-file-name (car (split-string first-directory "/" t)) root)))
           (database (and chapter (expand-file-name ".annotations/notes" chapter))))
      (when (and database (file-in-directory-p buffer-file-name root)
                 (file-directory-p (file-name-directory database))
                 (not (file-in-directory-p buffer-file-name (file-name-directory database)))
                 (not (equal database (and (boundp 'annotate-file) annotate-file))))
        ;; Major-mode hooks run before Emacs applies directory-local variables.
        (let ((active (bound-and-true-p annotate-mode)))
          (when active (annotate-mode -1))
          (setq-local programming-handbook-annotations-directory chapter
                      annotate-file database
                      annotate-file-buffer-local nil)
          (when active (annotate-mode 1)))))))

(provide 'programming-handbook-annotations)
