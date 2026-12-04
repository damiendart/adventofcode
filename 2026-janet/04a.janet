# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile '(split :s+ (group (some (capture (set "roygvb?")))))))

(defn solve [input]
  (def parsed (peg/match parser input))
  (var count 0)

  (each barcode parsed
    (var x 1)
    (while (<= x (length barcode))
      (var passed true)
      (def sequence (array/new-filled x "?"))

      (var y 0)
      (while (< y (length barcode))
        (def sequence-index (mod y x))
        (def barcode-value (barcode y))
        (def sequence-value (sequence sequence-index))

        (if (and (not (= barcode-value "?")) (= sequence-value "?"))
          (set (sequence sequence-index) barcode-value)
          (if (and (not (= barcode-value "?")) (not (= sequence-value barcode-value)))
            ((set passed false) (break))

            (++ y))))

      (if (true? passed) ((+= count (length sequence)) (break)))
      (++ x)))
  count)

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
