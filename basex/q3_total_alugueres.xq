(:
  Consulta 3: total de alugueres em todas as estações.

  Somamos os alugueres ativos aos terminados. O resultado com os dados de
  exemplo deve ser: total 40, ativos 6, terminados 34.
:)
let $bd := collection('citypedal')
let $ativos := count($bd//alugueresAtivos/aluguer)
let $terminados := count($bd//alugueresTerminados/aluguer)
return
  <totalAlugueres total="{ $ativos + $terminados }"
                  ativos="{ $ativos }"
                  terminados="{ $terminados }"/>
