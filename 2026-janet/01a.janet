# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile ~{:main (split :s (number :d+))}))

(defn solve [input]
  (product (take -3 (map |(get $ 0) (sort (pairs (frequencies (peg/match parser input))) (fn [a b] (< (get a 1) (get b 1))))))))

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
