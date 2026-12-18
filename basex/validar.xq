(:
  validar.xq: valida os documentos XML contra o XSD.

  Guarda este ficheiro na MESMA pasta que rede.xsd, rede.xml e rede_invalido.xml.
  static-base-uri() é a pasta onde o ficheiro .xq está guardado, e resolve-uri
  junta-lhe o nome de cada ficheiro, para não escrevermos caminhos absolutos
  (o enunciado pede que se evitem).

  validate:xsd-report devolve um relatório com <status>valid</status> ou
  <status>invalid</status> e a mensagem do erro.
:)
let $xsd := string(resolve-uri('rede.xsd', static-base-uri()))
for $ficheiro in ('rede.xml', 'rede_invalido.xml')
let $xml := string(resolve-uri($ficheiro, static-base-uri()))
return
  <ficheiro nome="{ $ficheiro }">
    { validate:xsd-report($xml, $xsd) }
  </ficheiro>
