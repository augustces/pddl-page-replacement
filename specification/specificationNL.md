# Domínio: Gerenciamento de memória e substituição de páginas

## 1. Objetivo e escopo

O sistema representa um ambiente simplificado de gerenciamento de memória virtual, no qual páginas são mantidas temporariamente na memória física e podem ser removidas para liberar espaço para outras páginas.

A memória física é dividida em quadros, cada um capaz de armazenar uma única página por vez. Quando todos os quadros estão ocupados e uma nova página precisa ser carregada, o sistema deve selecionar uma página residente para substituição.

As páginas podem estar limpas ou modificadas. Essa distinção determina quais procedimentos precisam ser realizados antes que uma página seja removida da memória.

O objetivo do sistema é permitir a substituição de páginas e a disponibilização de quadros para novas páginas, preservando os dados que foram modificados durante sua permanência na memória.

## 2. Entidades e recursos

O ambiente contém os seguintes elementos:

Páginas: representam unidades de dados que podem ser carregadas na memória física. Cada página possui um conteúdo que pode ser consultado ou modificado.

Quadros de memória: representam as posições disponíveis na memória física. Cada quadro pode armazenar, no máximo, uma página.

Armazenamento secundário: representa o dispositivo utilizado para manter uma cópia persistente dos dados das páginas.

As páginas e os quadros possuem identificações individuais. Uma página pode estar armazenada em um quadro de memória ou permanecer fora da memória física, enquanto os quadros podem estar ocupados ou livres.

## 3. Organização e estados da memória

Cada página pode apresentar um dos seguintes estados:

Página residente: encontra-se carregada em um quadro da memória física.

Página não residente: não está carregada em nenhum quadro da memória física.

Página limpa: encontra-se na memória e não possui alterações pendentes de gravação. Seu conteúdo corresponde à versão preservada no armazenamento secundário.

Página modificada: encontra-se na memória e sofreu alterações desde sua última sincronização com o armazenamento secundário. Portanto, sua versão atual contém dados que ainda não foram preservados no armazenamento.

Uma página modificada pode conter informações diferentes daquelas existentes em sua cópia armazenada. Uma página limpa, por outro lado, possui uma cópia atualizada no armazenamento secundário.

Os quadros de memória podem estar livres ou ocupados. Um quadro ocupado contém exatamente uma página residente, enquanto um quadro livre não contém nenhuma página.

Cada página residente ocupa exatamente um quadro, e um mesmo quadro não pode armazenar duas páginas simultaneamente. Uma página não pode ocupar mais de um quadro ao mesmo tempo.

## 4. Regras de funcionamento

O gerenciamento de memória deve respeitar as seguintes regras:

Uma página somente pode ser modificada enquanto estiver residente na memória física.

Quando uma página residente sofre uma alteração, ela passa a ser considerada modificada.

Uma página modificada permanece nesse estado enquanto suas alterações não forem completamente gravadas no armazenamento secundário.

Quando todas as alterações de uma página modificada são gravadas com sucesso no armazenamento secundário, ela passa a ser considerada limpa.

Uma página limpa possui uma cópia atualizada no armazenamento secundário, de modo que pode ser removida da memória sem a necessidade de uma nova operação de escrita.

Uma página modificada não pode ser removida da memória antes que suas alterações tenham sido completamente preservadas no armazenamento secundário.

A remoção de uma página residente libera o quadro que ela ocupava.

Uma página não residente não ocupa nenhum quadro de memória.

Um quadro somente pode receber uma nova página quando estiver livre.

O sistema não pode exceder a quantidade de quadros de memória disponíveis.

## 5. Operações do sistema

### 5.1. Modificar página

O sistema pode modificar o conteúdo de uma página que esteja carregada na memória física.

Após uma modificação, a página passa a ser considerada modificada, pois seu conteúdo atual deixa de corresponder à cópia preservada no armazenamento secundário.

Páginas que não estão residentes não podem ser modificadas por essa operação.

### 5.2. Selecionar página para substituição

Quando não existem quadros livres e uma nova página precisa ser carregada, o sistema deve selecionar uma página residente para substituição.

A página selecionada deve estar atualmente carregada na memória. A seleção não remove a página nem altera seu conteúdo ou seu estado de modificação.

O sistema pode selecionar tanto páginas limpas quanto páginas modificadas, desde que respeite os procedimentos necessários para cada situação.

Não é estabelecido um algoritmo específico para escolher a página substituta. A seleção considera apenas a disponibilidade da página para participar do processo de substituição.

### 5.3. Gravar página modificada no armazenamento secundário

Quando uma página modificada é selecionada para substituição, suas alterações devem ser gravadas no armazenamento secundário antes que ela seja removida da memória.

A operação de escrita somente pode ser realizada sobre uma página residente que esteja modificada.

A conclusão bem-sucedida da operação atualiza a cópia da página no armazenamento secundário, fazendo com que ela passe a ser considerada limpa.

Iniciar uma operação de escrita não significa que ela foi concluída. A página somente pode ser considerada limpa depois que a gravação tiver sido finalizada com sucesso.

Uma página que já está limpa não precisa passar por essa operação novamente para ser substituída.

### 5.4. Remover página da memória

Uma página selecionada pode ser removida de seu quadro de memória para disponibilizar espaço.

A remoção somente pode ocorrer quando a página estiver limpa. Dessa forma, uma página modificada somente poderá ser removida depois que suas alterações forem preservadas no armazenamento secundário.

Após a remoção, a página deixa de estar residente e o quadro que ela ocupava passa a ficar livre.

A operação não pode remover uma página que já esteja fora da memória ou que ainda possua alterações pendentes de gravação.

### 5.5. Carregar página na memória

Uma página não residente pode ser carregada na memória física quando existir pelo menos um quadro livre.

A operação associa a página a um quadro disponível, tornando-a residente.

Uma página carregada a partir de uma cópia atualizada do armazenamento secundário é considerada limpa após sua entrada na memória.

O carregamento não pode ocorrer em um quadro que já esteja ocupado por outra página.

## 6. Objetivo do processo

O objetivo do gerenciamento de memória é permitir que uma página não residente seja carregada na memória física, disponibilizando um quadro para sua utilização.

Quando todos os quadros estiverem ocupados, o sistema deverá selecionar uma página residente para substituição e realizar os procedimentos necessários para liberar seu quadro.

Caso a página selecionada esteja limpa, ela poderá ser removida diretamente. Caso esteja modificada, será necessário concluir a gravação de suas alterações no armazenamento secundário antes de removê-la.

O processo é considerado concluído quando a página solicitada estiver residente na memória física, sem que nenhuma das regras de preservação de dados tenha sido violada.

## 7. Restrições e situações proibidas

O sistema não deve permitir as seguintes situações:

Remover uma página modificada sem que suas alterações tenham sido gravadas com sucesso no armazenamento secundário.

Considerar uma página limpa enquanto existirem alterações pendentes de gravação.

Carregar uma página em um quadro que esteja ocupado.

Associar duas páginas diferentes ao mesmo quadro simultaneamente.

Associar uma mesma página a dois quadros simultaneamente.

Modificar uma página que não esteja residente na memória.

Remover uma página que não esteja residente na memória.

Carregar uma página que já esteja residente em outro quadro.

A preservação dos dados das páginas modificadas é uma condição obrigatória durante todo o processo de substituição.
