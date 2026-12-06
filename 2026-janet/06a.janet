# This file was written by Damien Dart, <damiendart@pobox.com>. This is
# free and unencumbered software released into the public domain. For
# more information, please refer to the accompanying "UNLICENCE" file.

(def parser (peg/compile '(split :s+ (group (sequence (number :d+) "-" (group (some (sequence (number :d+) (any ",")))))))))

(defn solve [input]
  (def parsed (peg/match parser input))
  (var nodes @{})

  (loop [line :in parsed]
    (set (nodes (line 0)) (array/concat (if (nil? (nodes (line 0))) @[] (nodes (line 0))) (line 1)))
    (loop [x :in (line 1)]
      (set (nodes x) (array/concat (if (nil? (nodes x)) @[] (nodes x)) (line 0)))))

  (while (> (length nodes) 1)
    (loop [x :in (keys nodes)]
      (if (not (= (length (nodes x)) 4))
        (set (nodes x) nil)))

    (loop [y :in (keys nodes)]
      (set (nodes y) (filter |(not (nil? (in nodes $))) (nodes y)))))

  (first (keys nodes)))

(defn main [&] (->> (file/read stdin :all) string/trim solve pp))
