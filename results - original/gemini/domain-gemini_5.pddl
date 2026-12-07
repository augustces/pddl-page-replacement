(define (domain gerenciamento-memoria-substituicao-paginas)
  (:requirements :strips :typing :negative-preconditions)

  (:types
    pagina quadro
  )

  (:predicates
    (residente ?p - pagina)
    (nao-residente ?p - pagina)
    (limpa ?p - pagina)
    (modificada ?p - pagina)
    (em-quadro ?p - pagina ?q - quadro)
    (quadro-livre ?q - quadro)
    (quadro-ocupado ?q - quadro)
    (selecionada-substituicao ?p - pagina)
    (sem-quadro-livre)
  )

  (:action modificar-pagina
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (residente ?p)
      (em-quadro ?p ?q)
      (not (nao-residente ?p))
    )
    :effect (and
      (modificada ?p)
      (not (limpa ?p))
    )
  )

  (:action selecionar-pagina-substituicao
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (sem-quadro-livre)
      (residente ?p)
      (em-quadro ?p ?q)
      (not (nao-residente ?p))
      (not (selecionada-substituicao ?p))
    )
    :effect (and
      (selecionada-substituicao ?p)
    )
  )

  (:action gravar-pagina-armazenamento-secundario
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (residente ?p)
      (em-quadro ?p ?q)
      (modificada ?p)
      (not (limpa ?p))
      (not (nao-residente ?p))
    )
    :effect (and
      (limpa ?p)
      (not (modificada ?p))
    )
  )

  (:action remover-pagina-memoria
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (residente ?p)
      (em-quadro ?p ?q)
      (limpa ?p)
      (not (modificada ?p))
      (not (nao-residente ?p))
      (not (quadro-livre ?q))
      (quadro-ocupado ?q)
    )
    :effect (and
      (nao-residente ?p)
      (not (residente ?p))
      (not (em-quadro ?p ?q))
      (not (limpa ?p))
      (not (selecionada-substituicao ?p))
      (quadro-livre ?q)
      (not (quadro-ocupado ?q))
      (not (sem-quadro-livre))
    )
  )

  (:action carregar-pagina-memoria
    :parameters (?p - pagina ?q - quadro)
    :precondition (and
      (nao-residente ?p)
      (not (residente ?p))
      (quadro-livre ?q)
      (not (quadro-ocupado ?q))
      (not (modificada ?p))
    )
    :effect (and
      (residente ?p)
      (not (nao-residente ?p))
      (em-quadro ?p ?q)
      (limpa ?p)
      (not (modificada ?p))
      (quadro-ocupado ?q)
      (not (quadro-livre ?q))
    )
  )
)