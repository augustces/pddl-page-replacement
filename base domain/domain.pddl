(define (domain page-replacement)

  (:requirements :strips :typing :negative-preconditions :universal-preconditions)

  (:types
    page
    frame
  )

  (:predicates
    ;; a página está carregada no quadro (residente naquele quadro)
    (stored ?p - page ?f - frame)
    ;; a página está residente (em algum quadro)
    (resident ?p - page)
    ;; o quadro está livre (quadro ocupado = não livre)
    (free ?f - frame)
    ;; a página residente tem alterações pendentes de gravação
    (dirty ?p - page)
    ;; a página residente corresponde à cópia do armazenamento secundário
    (clean ?p - page)
    ;; a página foi escolhida para substituição
    (selected ?p - page)
  )

  ;; Modificar página (somente se residente)
  (:action modify-page
    :parameters (?p - page)
    :precondition (and
      (resident ?p)
    )
    :effect (and
      (dirty ?p)
      (not (clean ?p))
    )
  )

  ;; Selecionar página para substituição
  ;; (somente quando não há quadros livres; não altera estado de modificação)
  (:action select-page
    :parameters (?p - page ?f - frame)
    :precondition (and
      (resident ?p)
      (not (selected ?p))
      (forall (?f2 - frame) (not (free ?f2)))

    )
    :effect (selected ?p)
  )

  ;; Gravar página modificada no armazenamento secundário
  ;; (a gravação é tratada como concluída com sucesso: a página fica limpa)
  (:action write-back
    :parameters (?p - page ?f - frame)
    :precondition (and
      (resident ?p)
      (dirty ?p)
      (selected ?p)
    )
    :effect (and
      (clean ?p)
      (not (dirty ?p))
    )
  )

  ;; Remover página da memória (somente se selecionada e limpa)
  (:action evict-page
    :parameters (?p - page ?f - frame)
    :precondition (and
      (resident ?p)
      (stored ?p ?f)
      (selected ?p)
      (clean ?p)
      (not (dirty ?p))
    )
    :effect (and
      (not (stored ?p ?f))
      (not (resident ?p))
      (not (clean ?p))
      (not (selected ?p))
      (free ?f)
    )
  )

  ;; Carregar página na memória (página não residente, quadro livre)
  (:action load-page
    :parameters (?p - page ?f - frame)
    :precondition (and
      (not (resident ?p))
      (free ?f)
    )
    :effect (and
      (stored ?p ?f)
      (resident ?p)
      (clean ?p)
      (not (free ?f))
      (not (dirty ?p))
    )
  )
)
