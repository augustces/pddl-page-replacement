
(define (problem test-c2)
  (:domain page-replacement)

  (:objects
    A B - page
    F1 - frame
  )

  (:init
    (stored A F1)
    (clean A)
    (resident A)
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
