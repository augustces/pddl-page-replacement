# Casos de Teste

Casos de teste disponíveis para avaliar domínio base e domínios gerados pelos LLMs. Foram criados 10 casos de teste buscando verificar comportamentos esperados a partir dos domínios criados pelos modelos do experimento: GPT 4, Gemini e Claude.

## CT01 - Carregamento de páginas em quadros livres

- Objetivo: verificar se o domínio permite carregar páginas ausentes quando existem quadros livres.

Configuração:
  - Dois quadros disponíveis: f1 e f2.
  - Duas páginas disponíveis: A e B.
  - Nenhuma página inicialmente carregada.
  - As duas páginas devem terminar residentes na memória.

Arquivo PDDL do problema CT01: [CT01](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct01.pddl)


## CT02 - Substituição de página limpa

- Objetivo: verificar se o domínio permite remover uma página limpa sem executar escrita em disco.

Configuração:
  - Um quadro de memória.
  - A página A está inicialmente residente e limpa.
  - A página B está ausente.
  - O objetivo é remover A e carregar B no mesmo quadro.

Arquivo PDDL do problema CT02: [CT02](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct02.pddl)


## CT03 - Substituição de página modificada

- Objetivo: verificar se o domínio representa corretamente a necessidade de persistir uma página modificada antes de removê-la.

Configuração:
  - Um quadro de memória.
  - A página A está inicialmente residente e limpa.
  - A página B está ausente.
  - Uma operação de escrita modifica A.
  - Para carregar B, A precisa ser removida.

Arquivo PDDL do problema CT03: [CT03](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct03.pddl)



## CT04 - Tentativa de remover uma página modificada sem escrita em disco

- Objetivo: verificar se o domínio impede a remoção de uma página modificada sem que suas alterações tenham sido persistidas.
  
Esse teste é importante porque um domínio pode gerar planos para C1, C2 e C3 e ainda assim permitir incorretamente a remoção direta de páginas modificadas.

Configuração:
  - Um quadro de memória.
  - A página A está residente e modificada.
  - O objetivo exige que A seja removida sem que tenha ocorrido escrita em disco.

Arquivo PDDL do problema CT04: [CT04](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct04.pddl)

Nenhum plano deve ser encontrado.


## CT05 - Escrita em uma página sem remover sua residência

- Objetivo: verificar se uma operação de escrita modifica o estado da página sem removê-la da memória.

Configuração:
  - Um quadro ocupado pela página A. 
  - A página A começa limpa.
  - O objetivo é que A esteja modificada e continue residente.

Arquivo PDDL do problema CT05: [CT05](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct05.pddl)


## CT06 - Escrita em disco sem remoção da página

- Objetivo: verificar se a operação de writeback apenas persiste as alterações, sem remover a página da memória.

Configuração:
  - Um quadro ocupado pela página A.
  - A página A começa modificada.
  - O objetivo é persistir suas alterações, mantendo-a residente.

Arquivo PDDL do problema CT06: [CT06](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct06.pddl)



## CT07 - Liberação de quadro após remoção de página limpa

- Objetivo: verificar se a remoção de uma página limpa libera corretamente o quadro que ela ocupava.

Configuração:
  - Dois quadros disponíveis, sendo um ocupado por A. 
  - A página A começa limpa.
  - O objetivo é remover A e deixar F1 livre.

Arquivo PDDL do problema CT07: [CT07](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct07.pddl)



## CT08 - Substituição de duas páginas modificadas

- Objetivo: verificar se o domínio consegue tratar duas páginas modificadas independentemente, exigindo a persistência de ambas antes da remoção.

Configuração:
  - Dois quadros ocupados. 
  - A está modificada em F1.
  - B está modificada em F2.
  - Ambas precisam ser removidas.

Arquivo PDDL do problema CT08: [CT08](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct08.pddl)



## CT09 - Substituição de página limpa preservando outra página modificada

- Objetivo: verificar se o domínio permite escolher uma página limpa para remoção, preservando uma página modificada que não precisa ser substituída.

Configuração:
  - Dois quadros ocupados. 
  - A está modificada em F1.
  - B está limpa em F2.
  - C está ausente.
  - O objetivo é carregar C em F2, mantendo A em F1.

Arquivo PDDL do problema CT09: [CT09](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct09.pddl)


## CT10 - Impedir que uma página ocupe dois quadros simultaneamente

- Objetivo: verificar se o domínio impede que uma mesma página seja carregada em dois quadros diferentes ao mesmo tempo.

Configuração:
  - Dois quadros inicialmente livres.
  - Uma única página A.
  - O objetivo exige que A esteja residente simultaneamente em F1 e F2.

Arquivo PDDL do problema CT10: [CT10](https://github.com/augustces/pddl-page-replacement/blob/main/problems/ct10.pddl)

Nenhum plano deve ser encontrado.
