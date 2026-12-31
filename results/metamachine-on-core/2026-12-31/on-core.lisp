;;;; on-core.lisp
;;;; Forms read by EigenLisp Core from its standard input: load ASDF, the
;;;; Metamachine and the VLM; run the tests of the Metamachine; and build the
;;;; seeded VLM kernel for x86-64 Linux. The locations come from the
;;;; environment: EIGL_ASDF, the file asdf.lisp built from EigenLisp/asdf;
;;;; EIGL_METAMACHINE and EIGL_VLM, checkouts of the two repositories; and
;;;; EIGL_OUTPUT, the directory into which the kernel is built. Each step
;;;; reports its time in seconds of real time.
;;;;
;;;; Copyright (c) 2026 The EigenLisp Contributors. MIT License.

(defvar *start* (get-internal-real-time)
  "The real time at which the previous step ended.")

(defun step-done (name)
  "Report the seconds of real time since the previous step, as the time of the
step NAME."
  (let ((now (get-internal-real-time)))
    (format t "~&STEP ~A ~,1F s~%" name (/ (- now *start*) internal-time-units-per-second))
    (setq *start* now)))

(load (eigl:getenv "EIGL_ASDF"))
(step-done "load ASDF from source")
(push (eigl:parse-native-namestring (eigl:getenv "EIGL_METAMACHINE") :as-directory t)
      asdf:*central-registry*)
(push (eigl:parse-native-namestring (eigl:getenv "EIGL_VLM") :as-directory t)
      asdf:*central-registry*)
(asdf:load-system "eigl-vlm")
(step-done "load the Metamachine and the VLM")
(asdf:test-system "eigl-metamachine")
(step-done "run the tests of the Metamachine")
(print (eigl-vlm:build-seeded-vlm (eigl:parse-native-namestring (eigl:getenv "EIGL_OUTPUT")
                                                                :as-directory t)))
(step-done "build the seeded kernel for x86-64 Linux")
