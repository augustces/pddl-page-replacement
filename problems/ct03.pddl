
(define (problem test-c3)
  (:domain page-replacement)

  (:objects
    A B - page
    F1 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (dirty A)
    (not (resident B))
  )

  (:goal
    (and
      (not (resident A))
      (resident B)
      (stored B F1)
    )
  )
)
