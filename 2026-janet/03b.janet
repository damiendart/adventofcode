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

  (loop [x :range [0 width] y :range [0 height]]
    (var maximum (min (- width x) (- height y)))

    (loop [length :range [2 maximum]]
      (loop [rotation-step :range [1 (min length (- maximum 1))]]
        (var top-left {:x (+ x rotation-step) :y y})
        (var top-right {:x (+ x length) :y (+ y rotation-step)})
        (var bottom-right {:x (- (+ x length) rotation-step) :y (+ y length)})
        (var bottom-left {:x x :y (- (+ y length) rotation-step)})

        (when
          (and
            (= (get (get parsed (top-left :y) []) (top-left :x)) "#")
            (= (get (get parsed (top-right :y) []) (top-right :x)) "#")
            (= (get (get parsed (bottom-right :y) []) (bottom-right :x)) "#")
            (= (get (get parsed (bottom-left :y) []) (bottom-left :x)) "#"))
          (++ squares)))))

  squares)

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
