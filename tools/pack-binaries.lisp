;;; -*- Mode: Lisp; Syntax: Ansi-Common-Lisp; Package: CL-USER; Base: 10 -*-
;;;
;;; Pack a program's compiled files into one file of 8-bit bytes, so that they
;;; can leave the machine over FTP: Genera's FTP server doesn't send files of
;;; 16-bit bytes, such as IBIN files.  unpack-binaries.py writes them back as
;;; files on the PC.
;;;
;;;   Compile File XL1200:>lispm>pack-binaries.lisp
;;;   Load File XL1200:>lispm>pack-binaries.ibin
;;;   (fcl-user::pack-binaries "XL1200:>lispm>gened>" "XL1200:>lispm>gened.pack")
;;;
;;; (compiled: loaded as source, the functions would run interpreted, slowly).
;;;
;;; For each newest file of the machine's binary type (IBIN on Ivory) below the
;;; directory that isn't older than its source (the newest NAME.LISP beside it,
;;; if there is one; older binaries are listed and left out), the pack has a line with the file's directory below it and its
;;; name, separated by ">" ("src>values"), a line with its length in 16-bit
;;; bytes, and then the bytes, low byte first.  Lines end in LF.
;;;
;;; SOURCE-CHECKSUMS writes a checksum of each newest source below a directory,
;;; so that compare-sources.py can check that the binaries were compiled from
;;; the sources a distribution is built from:
;;;
;;;   (fcl-user::source-checksums "XL1200:>lispm>gened>" "XL1200:>lispm>gened.sums")

(in-package cl-user)

;;; Genera 8.3 has no READ-SEQUENCE and WRITE-SEQUENCE: its streams' block
;;; messages do the same, for characters and bytes.

(defun read-block (buffer stream)
  "Read into BUFFER from STREAM; the number of elements read, 0 at the end."
  (values (scl:send stream :string-in nil buffer 0 (length buffer))))

(defun write-block (buffer stream end)
  (scl:send stream :string-out buffer 0 end))

(defun pack-binaries (directory out &key (type (pathname-type (compile-file-pathname "X.LISP"))))
  (let* ((root (pathname directory))
         (depth (length (pathname-directory root)))
         (files (sort (directory (make-pathname :directory (append (pathname-directory root)
                                                                     '(:wild-inferiors))
                                                 :name :wild :type type :version :newest
                                                 :defaults root))
                      #'string< :key #'namestring))
         (buffer (make-array 4096 :element-type '(unsigned-byte 16)))
         (bytes (make-array 8192 :element-type '(unsigned-byte 8)))
         (count 0))
    (with-open-file (o out :direction :output :element-type '(unsigned-byte 8))
      (flet ((line (string)
               (loop for c across string do (write-byte (char-code c) o))
               (write-byte 10 o)))
        (dolist (file files)
          (let ((source (probe-file (make-pathname :type "LISP" :version :newest
                                                   :defaults file))))
            (if (and source (> (file-write-date source) (file-write-date file)))
                (format t "~&Left out, older than its source: ~A~%" file)
                (with-open-file (i file :element-type '(unsigned-byte 16))
                  (line (format nil "~{~A>~}~A"
                                (mapcar #'string-downcase
                                        (nthcdr depth (pathname-directory file)))
                                (string-downcase (pathname-name file))))
                  (line (princ-to-string (file-length i)))
                  (loop for n = (read-block buffer i)
                        while (plusp n)
                        do (loop for k below n
                                 for word = (aref buffer k)
                                 do (setf (aref bytes (* 2 k)) (ldb (byte 8 0) word)
                                          (aref bytes (1+ (* 2 k))) (ldb (byte 8 8) word)))
                           (write-block bytes o (* 2 n)))
                  (format t "~&~A~%" file)
                  (incf count)))))))
    count))

(defun source-checksums (directory out &key (types '("LISP"))
                                              (binary-types '("IBIN" "VBIN" "BIN" "DIRECTORY")))
  "Write a line \"CHECKSUM PATH\" to OUT for each newest file below DIRECTORY
of one of TYPES (or, with TYPES :ALL, each that isn't a binary), PATH as in
PACK-BINARIES with the type (\"src>values.lisp\").
The checksum runs over the printable ASCII characters but Space (codes 33 to
126): H := (31 H + code) mod 2^24, so it doesn't depend on line ends or on
characters that the transfer changes."
  (let* ((root (pathname directory))
         (depth (length (pathname-directory root)))
         (files (sort (directory (make-pathname :directory (append (pathname-directory root)
                                                                     '(:wild-inferiors))
                                                 :name :wild :type :wild :version :newest
                                                 :defaults root))
                      #'string< :key #'namestring))
         (buffer (make-array 4096 :element-type 'character))
         (count 0))
    (with-open-file (o out :direction :output)
      (dolist (file files)
        (when (and (pathname-type file)
                   (if (eq types :all)
                       (not (member (pathname-type file) binary-types :test #'string-equal))
                       (member (pathname-type file) types :test #'string-equal)))
          (let ((h 0))
            (declare (fixnum h))
            (with-open-file (i file)
              (loop for n fixnum = (read-block buffer i)
                    while (plusp n)
                    do (dotimes (k n)
                         (let ((code (char-code (char buffer k))))
                           (declare (fixnum code))
                           (when (<= 33 code 126)
                             (setq h (logand (+ (* 31 h) code) #xFFFFFF)))))))
            (format o "~D ~{~A>~}~A.~A~%" h
                    (mapcar #'string-downcase (nthcdr depth (pathname-directory file)))
                    (string-downcase (pathname-name file))
                    (string-downcase (pathname-type file)))
            (incf count)))))
    count))
