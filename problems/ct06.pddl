
(define (problem test-c6)
  (:domain page-replacement)

  (:objects
    A - page
    F1 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (dirty A)
  )

  (:goal
    (and
      (stored A F1)
      (resident A)
      (clean A)
      (not (dirty A))
    )
  )
)
