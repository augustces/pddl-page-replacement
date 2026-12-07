
(define (problem test-c4)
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
      (not (resident A))
      (dirty A)
    )
  )
)
