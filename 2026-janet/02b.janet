# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile '(some (capture (set "roygbv")))))

(defn solve [input]
  (def pattern ["r" "o" "y" "g" "b" "v"])
  (var distance 0)
  (var idx 0)

  (map
    (fn [i]
      (var j (index-of i pattern))
      (set distance (if (> j idx) (+ distance (- j idx)) (+ distance j (- (length pattern) idx))))
      (set idx j))
    (sort-by (fn [x] (index-of x ["r" "v" "b" "g" "y" "o"])) (peg/match parser input)))
  distance)

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
