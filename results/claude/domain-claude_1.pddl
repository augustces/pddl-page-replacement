(define (domain page-replacement)
  (:requirements :strips :typing :negative-preconditions)

  (:types
    page frame
  )

  (:predicates
    ;; Página carregada em um frame de memória
    (resident ?p - page)
    ;; Associação entre página residente e o frame que ela ocupa
    (stored ?p - page ?q - frame)
    ;; frame ocupado por uma página
    (occupied ?q - frame)
    ;; Página residente com alterações pendentes de gravação
    (dirty ?p - page)
    ;; Página residente com cópia atualizada no armazenamento secundário
    (clean ?p - page)
    ;; Página selected para substituição
    (selected ?p - page)
    ;; Operação de escrita iniciada, porém ainda não concluída
    (gravando ?p - page)
    ;; Página não residente possui cópia atualizada no armazenamento secundário
    (copia-atualizada ?p - page)
  )

  ;; 5.1 Modificar página
  (:action modify-page
    :parameters (?p - page)
    :precondition (and
      (resident ?p)
      (not (gravando ?p))
    )
    :effect (and
      (dirty ?p)
      (not (clean ?p))
      (not (copia-atualizada ?p))
    )
  )

  ;; 5.2 Selecionar página para substituição
  (:action select-page
    :parameters (?p - page)
    :precondition (and
      (resident ?p)
      (not (selected ?p))
    )
    :effect (selected ?p)
  )

  ;; 5.3 Gravar página dirty no armazenamento secundário (início)
  (:action write-back
    :parameters (?p - page)
    :precondition (and
      (resident ?p)
      (dirty ?p)
      (selected ?p)
      (not (gravando ?p))
    )
    :effect (gravando ?p)
  )

  ;; 5.3 Gravar página dirty no armazenamento secundário (conclusão)
  (:action write-page
    :parameters (?p - page)
    :precondition (and
      (resident ?p)
      (dirty ?p)
      (gravando ?p)
    )
    :effect (and
      (not (gravando ?p))
      (not (dirty ?p))
      (clean ?p)
      (copia-atualizada ?p)
    )
  )

  ;; 5.4 Remover página da memória
  (:action evict-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (resident ?p)
      (selected ?p)
      (clean ?p)
      (not (dirty ?p))
      (not (gravando ?p))
      (stored ?p ?q)
      (occupied ?q)
    )
    :effect (and
      (not (resident ?p))
      (not (stored ?p ?q))
      (not (occupied ?q))
      (not (clean ?p))
      (not (selected ?p))
    )
  )

  ;; 5.5 Carregar página na memória
  (:action load-page
    :parameters (?p - page ?q - frame)
    :precondition (and
      (not (resident ?p))
      (not (occupied ?q))
      (copia-atualizada ?p)
    )
    :effect (and
      (resident ?p)
      (stored ?p ?q)
      (occupied ?q)
      (clean ?p)
      (not (dirty ?p))
      (not (selected ?p))
      (not (gravando ?p))
    )
  )
)