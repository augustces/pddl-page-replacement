(define (domain page-replacement)
  (:requirements :strips :typing :negative-preconditions)

  (:types
    page frame
  )

  (:predicates
    (resident ?p - page)
    (non-resident ?p - page)
    (clean ?p - page)
    (dirty ?p - page)
    (stored ?p - page ?q - frame)
    (free ?q - frame)
    (occupied ?q - frame)
    (selected ?p - page)
    (sstored-livre)
  )

  (:action modify-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (resident ?p)
      (stored ?p ?q)
      (not (non-resident ?p))
    )
    :effect (and
      (dirty ?p)
      (not (clean ?p))
    )
  )

  (:action select-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (sstored-livre)
      (resident ?p)
      (stored ?p ?q)
      (not (non-resident ?p))
      (not (selected ?p))
    )
    :effect (and
      (selected ?p)
    )
  )

  (:action write-back
    :parameters (?p - page ?q - frame)
    :precondition (and
      (resident ?p)
      (stored ?p ?q)
      (dirty ?p)
      (not (clean ?p))
      (not (non-resident ?p))
    )
    :effect (and
      (clean ?p)
      (not (dirty ?p))
    )
  )

  (:action evict-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (resident ?p)
      (stored ?p ?q)
      (clean ?p)
      (not (dirty ?p))
      (not (non-resident ?p))
      (not (free ?q))
      (occupied ?q)
    )
    :effect (and
      (non-resident ?p)
      (not (resident ?p))
      (not (stored ?p ?q))
      (not (clean ?p))
      (not (selected ?p))
      (free ?q)
      (not (occupied ?q))
      (not (sstored-livre))
    )
  )

  (:action load-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (non-resident ?p)
      (not (resident ?p))
      (free ?q)
      (not (occupied ?q))
      (not (dirty ?p))
    )
    :effect (and
      (resident ?p)
      (not (non-resident ?p))
      (stored ?p ?q)
      (clean ?p)
      (not (dirty ?p))
      (occupied ?q)
      (not (free ?q))
    )
  )
)