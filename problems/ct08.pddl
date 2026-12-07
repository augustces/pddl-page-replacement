
(define (problem test-c8)
  (:domain page-replacement)

  (:objects
    A B - page
    F1 F2 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (dirty A)
    (not (clean A) )

    (stored B F2)
    (resident B)
    (dirty B)
    (not (clean B))
  )

  (:goal
    (and
      (clean A)
      (clean B)
      (not (resident A))
      (not (resident B))
      (free F1)
      (free F2)
    )
  )
)
