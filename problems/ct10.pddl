
(define (problem test-c10)
  (:domain page-replacement)

  (:objects
    A - page
    F1 F2 - frame
  )

  (:init
    (free F1)
    (free F2)
  )

  (:goal
    (and
      (stored A F1)
      (stored A F2)
    )
  )
)
