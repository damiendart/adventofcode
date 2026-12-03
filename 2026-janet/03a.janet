# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile '(split :s+ (group (some (capture (set ".#")))))))

(defn solve [input]
  (def parsed (peg/match parser input))
  (def width ((map length parsed) 0))
  (def height (length parsed))
  (var squares 0)

  (loop [x :range [0 width] y :range [0 height]]
    (loop [length :range [1 (min (- width x) (- height y))]]
      (when
        (and
          (= ((parsed y) x) "#")
          (= ((parsed y) (+ x length)) "#")
          (= ((parsed (+ y length)) x) "#")
          (= ((parsed (+ y length)) (+ x length)) "#"))
        (++ squares))))

  squares)

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
