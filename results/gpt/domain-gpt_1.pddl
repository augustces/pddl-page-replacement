(define (domain page-replacement)

    (:requirements
        :strips
        :typing
        :adl
    )

    (:types
        page
        frame
    )

    (:predicates

        ;; Memory residency and frame allocation
        (resident ?p - page)
        (not-resident ?p - page)
        (stored ?p - page ?f - frame)
        (free ?f - frame)
        (occupied ?f - frame)

        ;; Page modification and secondary storage
        (clean ?p - page)
        (dirty ?p - page)
        (stored-current ?p - page)

        ;; Page replacement
        (selected ?p - page)

        ;; Write operation status
        (write-in-progress ?p - page)
    )

    ;; 1. Modify a resident page
    (:action modify-page

        :parameters (?p - page)

        :precondition
            (and
                (resident ?p)
                (clean ?p)
                (stored-current ?p)
                (not (write-in-progress ?p))
            )

        :effect
            (and
                (dirty ?p)
                (not (clean ?p))
                (not (stored-current ?p))
            )
    )

    ;; 2. Select a resident page for replacement.
    ;; Selection is allowed only when all memory frames are occupied.
    ;; Selecting a page does not change its contents or modification state.
    (:action select-page

        :parameters (?p - page)

        :precondition
            (and
                (resident ?p)
                (not (selected ?p))
                (forall
                    (?f - frame)
                    (occupied ?f)
                )
            )

        :effect
            (selected ?p)
    )

    ;; 3. Start writing a dirty page to secondary storage.
    ;; Starting the operation does not make the page clean.
    (:action write-back

        :parameters (?p - page)

        :precondition
            (and
                (resident ?p)
                (selected ?p)
                (dirty ?p)
                (not (clean ?p))
                (not (stored-current ?p))
                (not (write-in-progress ?p))
            )

        :effect
            (write-in-progress ?p)
    )

    ;; 4. Complete the write operation successfully.
    ;; Only after completion is the page considered clean.
    (:action complete-write-page

        :parameters (?p - page)

        :precondition
            (and
                (resident ?p)
                (selected ?p)
                (dirty ?p)
                (write-in-progress ?p)
            )

        :effect
            (and
                (clean ?p)
                (stored-current ?p)
                (not (dirty ?p))
                (not (write-in-progress ?p))
            )
    )

    ;; 5. Remove a selected clean page from memory.
    ;; dirty pages cannot be removed before successful writing.
    (:action evict-page

        :parameters
            (?p - page
             ?f - frame)

        :precondition
            (and
                (resident ?p)
                (selected ?p)
                (clean ?p)
                (stored-current ?p)
                (stored ?p ?f)
                (occupied ?f)
                (not (write-in-progress ?p))
            )

        :effect
            (and
                (not (resident ?p))
                (not (stored ?p ?f))
                (not (occupied ?f))
                (free ?f)
                (not (selected ?p))
                (not (clean ?p))
            )
    )

    ;; 6. Load a nonresident page from an updated secondary-storage copy.
    ;; The destination frame must be free.
    (:action load-page

        :parameters
            (?p - page
             ?f - frame)

        :precondition
            (and
                (not (resident ?p))
                (not (selected ?p))
                (not (stored ?p ?f))
                (free ?f)
                (stored-current ?p)
            )

        :effect
            (and
                (resident ?p)
                (clean ?p)
                (stored ?p ?f)
                (occupied ?f)
                (not (not-resident ?p))
                (not (free ?f))
            )
    )
)