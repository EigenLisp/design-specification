;;;; on-sbcl.lisp
;;;; Build the seeded VLM kernel for x86-64 Linux on SBCL, with the
;;;; locations of on-core.lisp taken from the same variables of the
;;;; environment, and run the tests of the Metamachine, for comparison.
;;;;
;;;; Copyright (c) 2026 The EigenLisp Contributors. MIT License.

(require "asdf")

(defun location (variable)
  "The directory named by the environment VARIABLE."
  (uiop:ensure-directory-pathname (uiop:getenv variable)))

(push (location "EIGL_METAMACHINE") asdf:*central-registry*)
(push (location "EIGL_VLM") asdf:*central-registry*)
(asdf:load-system "eigl-vlm")
(let ((start (get-internal-real-time)))
  (asdf:test-system "eigl-metamachine")
  (format t "~&STEP run the tests of the Metamachine ~,2F s~%"
          (/ (- (get-internal-real-time) start) internal-time-units-per-second)))
(let ((start (get-internal-real-time)))
  (print (eigl-vlm:build-seeded-vlm (location "EIGL_OUTPUT")))
  (format t "~&STEP build the seeded kernel for x86-64 Linux ~,2F s~%"
          (/ (- (get-internal-real-time) start) internal-time-units-per-second)))
