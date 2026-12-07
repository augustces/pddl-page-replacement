
(define (problem test-c5)
  (:domain page-replacement)

  (:objects
    A - page
    F1 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (clean A)
  )

  (:goal
    (and
      (stored A F1)
      (resident A)
      (dirty A)
    )
  )
)
