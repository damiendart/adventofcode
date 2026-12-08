# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile ~{:main (sequence :seed "\n" :start "\n" :length)
                           :seed (sequence "Seed: " (capture :w+))
                           :start (sequence "Password start: " (number :d+))
                           :length (sequence "Password length: " (number :d+))}))

(defn solve [input]
  (def parsed (peg/match parser input))
  (var seed (parsed 0))
  (var start (parsed 1))
  (var len (parsed 2))
  (var i 0)

  (while (> (+ start len) (length seed))
    (set seed (string/join [seed (string/reverse (string/slice seed i (+ i i 1)))]))
    (++ i))

  (string/slice seed (- start 1) (+ start len -1)))

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
