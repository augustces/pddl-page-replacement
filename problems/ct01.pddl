
(define (problem test-c1)
  (:domain page-replacement)

  (:objects
    A B - page
    F1 F2 - frame
  )

  (:init
    (free F1)
    (free F2)
  )

  (:goal
    (and
      (resident A)
      (resident B)
      (stored A F1)
      (stored B F2)
    )
  )
)
