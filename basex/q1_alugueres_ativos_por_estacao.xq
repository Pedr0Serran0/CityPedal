(:
  Consulta 1: alugueres ativos por estação.

  collection('citypedal') abre a base de dados que criámos no BaseX.
  Para cada estação (for), construímos um elemento <estacao> com o código, o nome,
  a freguesia e o número de alugueres ativos, e copiamos lá para dentro os
  alugueres que estão na pasta alugueresAtivos.

  $e/..  significa "o pai de $e", ou seja, a freguesia onde a estação está.
:)
for $e in collection('citypedal')/rede/freguesia/estacao
return
  <estacao codigo="{ $e/@codigo }" nome="{ $e/nome }" freguesia="{ $e/../@nome }"
           totalAtivos="{ count($e/alugueresAtivos/aluguer) }">
    { $e/alugueresAtivos/aluguer }
  </estacao>
