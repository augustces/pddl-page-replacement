(define (domain gerenciamento-memoria-substituicao-paginas)
  (:requirements :strips :typing :negative-preconditions)

  (:types
    pagina quadro
  )

  (:predicates
    ;; Página carregada em um quadro de memória
    (residente ?p - pagina)
    ;; Associação entre página residente e o quadro que ela ocupa
    (em-quadro ?p - pagina ?q - quadro)
    ;; Quadro ocupado por uma página
    (quadro-ocupado ?q - quadro)
    ;; Página residente com alterações pendentes de gravação
    (modificada ?p - pagina)
    ;; Página residente com cópia atualizada no armazenamento secundário
    (limpa ?p - pagina)
    ;; Página selecionada para substituição
    (selecionada ?p - pagina)
    ;; Operação de escrita iniciada, porém ainda não concluída
    (gravando ?p - pagina)
    ;; Página não residente possui cópia atualizada no armazenamento secundário
    (copia-atualizada ?p - pagina)
  )

  ;; 5.1 Modificar página
  (:action modificar-pagina
    :parameters (?p - pagina)
    :precondition (and
      (residente ?p)
      (not (gravando ?p))
    )
    :effect (and
      (modificada ?p)
      (not (limpa ?p))
      (not (copia-atualizada ?p))
    )
  )

  ;; 5.2 Selecionar página para substituição
  (:action selecionar-pagina-para-substituicao
    :parameters (?p - pagina)
    :precondition (and
      (residente ?p)
      (not (selecionada ?p))
    )
    :effect (selecionada ?p)
  )

  ;; 5.3 Gravar página modificada no armazenamento secundário (início)
  (:action iniciar-gravacao-pagina
    :parameters (?p - pagina)
    :precondition (and
      (residente ?p)
      (modificada ?p)
      (selecionada ?p)
      (not (gravando ?p))
    )
    :effect (gravando ?p)
  )

  ;; 5.3 Gravar página modificada no armazenamento secundário (conclusão)
  (:action concluir-gravacao-pagina
    :parameters (?p - pagina)
    :precondition (and
      (residente ?p)
      (modificada ?p)
      (gravando ?p)
    )
    :effect (and
      (not (gravando ?p))
      (not (modificada ?p))
      (limpa ?p)
      (copia-atualizada ?p)
    )
  )

  ;; 5.4 Remover página da memória
  (:action remover-pagina
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (residente ?p)
      (selecionada ?p)
      (limpa ?p)
      (not (modificada ?p))
      (not (gravando ?p))
      (em-quadro ?p ?q)
      (quadro-ocupado ?q)
    )
    :effect (and
      (not (residente ?p))
      (not (em-quadro ?p ?q))
      (not (quadro-ocupado ?q))
      (not (limpa ?p))
      (not (selecionada ?p))
    )
  )

  ;; 5.5 Carregar página na memória
  (:action carregar-pagina
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (not (residente ?p))
      (not (quadro-ocupado ?q))
      (copia-atualizada ?p)
    )
    :effect (and
      (residente ?p)
      (em-quadro ?p ?q)
      (quadro-ocupado ?q)
      (limpa ?p)
      (not (modificada ?p))
      (not (selecionada ?p))
      (not (gravando ?p))
    )
  )
)