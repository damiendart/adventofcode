# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile ~{:whitespace (set " \t\r\f\n\0\v")
                           :button (choice :append :backspace :divide :multiply :octal :replace)
                           :append (/ (sequence "[" (number :d+) "]") ,|[:append $0])
                           :backspace (/ "[bksp]" ,|[:backspace])
                           :divide (/ (sequence "[/" (number :d+) "]") ,|[:divide $0])
                           :multiply (/ (sequence "[*" (number :d+) "]") ,|[:multiply $0])
                           :octal (/ "[oct]" ,|[:octal])
                           :replace (/ (sequence "[" (number :d+) "->" (number :d+) "]") ,|[:replace $0 $1])
                           :main (any (sequence (any :button) (any :whitespace)))}))

(defn calculate [buttons]
  (reduce
    (fn [carry button]
      (match button
        [:append x] (scan-number (string/format "%d%d" carry x))
        [:backspace] (if (or (< carry -9) (> carry 9))
                       (scan-number (string/slice (string/format "%d" carry) 0 -2))
                       0)
        [:divide x] (math/floor (/ carry x))
        [:multiply x] (* carry x)
        [:octal] (scan-number (string/format "%o" carry))
        [:replace x y] (->>
                         (string/format "%d" carry)
                         (string/replace-all (string/format "%d" x) (string/format "%d" y))
                         scan-number)))
    0
    buttons))

(defn solve [input]
  (def parsed (peg/match parser input))
  (def numbers @{})

  (loop [a :in parsed]
    (set (numbers (calculate [a])) true)
    (loop [b :in parsed]
      (set (numbers (calculate [a b])) true)
      (loop [c :in parsed]
        (set (numbers (calculate [a b c])) true))))

  (sum (keys numbers)))

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
