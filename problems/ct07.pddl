
(define (problem test-c7)
  (:domain page-replacement)

  (:objects
    A - page
    F1 F2 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (clean A)
    (free F2)
  )

  (:goal
    (and
      (not (resident A))
      (free F1)
      (free F2)
    )
  )
)
