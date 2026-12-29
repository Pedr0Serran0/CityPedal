(:
  Consulta 2: quantidade de bicicletas alugadas por freguesia.

  "Alugadas" quer dizer neste momento na rua, isto é, alugueres ativos.
  Para cada freguesia contamos os alugueres ativos de TODAS as estações dela
  (estacao/alugueresAtivos/aluguer). Freguesias sem alugueres aparecem com 0,
  porque o for percorre as freguesias e não os alugueres.
:)
<bicicletasPorFreguesia>{
  for $f in collection('citypedal')/rede/freguesia
  return
    <freguesia nome="{ $f/@nome }"
               bicicletasAlugadas="{ count($f/estacao/alugueresAtivos/aluguer) }"/>
}</bicicletasPorFreguesia>
