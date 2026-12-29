(:
  citypedal.xqm: REST API do CityPedal em RESTXQ.

  Onde guardar: na pasta "webapp" da instalação do BaseX
  (por exemplo  BaseX/webapp/citypedal.xqm). O servidor HTTP do BaseX
  descobre sozinho os módulos .xqm que estão nessa pasta.

  Cada função com a anotação %rest:path fica ligada a um endereço (URL).
  %rest:GET quer dizer que responde a pedidos GET.
:)
module namespace cp = 'http://citypedal.pt/api';

(: Nome da base de dados criada no BaseX :)
declare variable $cp:db := 'citypedal';

(:
  ENDPOINT 1a: alugueres ativos de TODAS as estações, agrupados por estação.
  GET /citypedal/estacoes/alugueres-ativos
:)
declare
  %rest:path('/citypedal/estacoes/alugueres-ativos')
  %rest:GET
  %rest:produces('application/xml')
  %output:indent('yes')
function cp:ativos-todas-estacoes() {
  <estacoes>{
    for $e in collection($cp:db)/rede/freguesia/estacao
    return
      <estacao codigo="{ $e/@codigo }" nome="{ $e/nome }" freguesia="{ $e/../@nome }"
               totalAtivos="{ count($e/alugueresAtivos/aluguer) }">
        { $e/alugueresAtivos/aluguer }
      </estacao>
  }</estacoes>
};

(:
  ENDPOINT 1b: alugueres ativos de UMA estação, pelo código.
  GET /citypedal/estacoes/BP0101/alugueres-ativos
  {$codigo} no caminho é uma variável: o valor do URL chega à função.
  Se o código não existir devolvemos o erro HTTP 404.
:)
declare
  %rest:path('/citypedal/estacoes/{$codigo}/alugueres-ativos')
  %rest:GET
  %rest:produces('application/xml')
  %output:indent('yes')
function cp:ativos-de-uma-estacao($codigo as xs:string) {
  let $e := collection($cp:db)/rede/freguesia/estacao[@codigo = $codigo]
  return
    if (empty($e))
    then web:error(404, 'Estacao nao encontrada: ' || $codigo)
    else
      <estacao codigo="{ $e/@codigo }" nome="{ $e/nome }" freguesia="{ $e/../@nome }"
               totalAtivos="{ count($e/alugueresAtivos/aluguer) }">
        { $e/alugueresAtivos/aluguer }
      </estacao>
};

(:
  ENDPOINT 2: quantidade de bicicletas alugadas por freguesia.
  GET /citypedal/freguesias/bicicletas-alugadas
:)
declare
  %rest:path('/citypedal/freguesias/bicicletas-alugadas')
  %rest:GET
  %rest:produces('application/xml')
  %output:indent('yes')
function cp:bicicletas-por-freguesia() {
  <bicicletasPorFreguesia>{
    for $f in collection($cp:db)/rede/freguesia
    return
      <freguesia nome="{ $f/@nome }"
                 bicicletasAlugadas="{ count($f/estacao/alugueresAtivos/aluguer) }"/>
  }</bicicletasPorFreguesia>
};

(:
  ENDPOINT 3: total de alugueres em todas as estações.
  GET /citypedal/alugueres/total
:)
declare
  %rest:path('/citypedal/alugueres/total')
  %rest:GET
  %rest:produces('application/xml')
  %output:indent('yes')
function cp:total-alugueres() {
  let $bd := collection($cp:db)
  let $ativos := count($bd//alugueresAtivos/aluguer)
  let $terminados := count($bd//alugueresTerminados/aluguer)
  return
    <totalAlugueres total="{ $ativos + $terminados }"
                    ativos="{ $ativos }"
                    terminados="{ $terminados }"/>
};

(:
  ENRIQUECIMENTO: alugueres ativos atrasados, isto é, cuja devolução prevista
  já passou. Por omissão compara com a hora atual; para testar com os dados
  de exemplo passa-se a hora no pedido:
  GET /citypedal/alugueres-ativos/atrasados?agora=2026-12-16T12:00:00
:)
declare
  %rest:path('/citypedal/alugueres-ativos/atrasados')
  %rest:GET
  %rest:query-param('agora', '{$agora}', '')
  %rest:produces('application/xml')
  %output:indent('yes')
function cp:atrasados($agora as xs:string) {
  let $ref := if ($agora = '') then current-dateTime() else xs:dateTime($agora)
  return
    <atrasados referencia="{ $ref }">{
      for $a in collection($cp:db)//alugueresAtivos/aluguer
      where xs:dateTime($a/dataHoraDevolucaoPrevista) lt $ref
      return
        <aluguer numero="{ $a/@numero }" estacao="{ $a/../../@codigo }"
                 utilizador="{ $a/utilizador/nome }"
                 devolucaoPrevista="{ $a/dataHoraDevolucaoPrevista }"/>
    }</atrasados>
};
