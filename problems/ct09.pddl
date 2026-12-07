
(define (problem test-c9)
  (:domain page-replacement)

  (:objects
    A B C - page
    F1 F2 - frame
  )

  (:init
    (stored A F1)
    (resident A)
    (dirty A)
    (not (clean A))

    (stored B F2)
    (resident B)
    (clean B)
  )

  (:goal
    (and
      (stored A F1)
      (resident A)
      (dirty A)
      (stored C F2)
      (resident C)
      (not (resident B))
    )
  )
)
