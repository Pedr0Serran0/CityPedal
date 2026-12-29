# CityPedal

Trabalho prático de Processo, Estruturação e Integração de Dados (PEID_DWDM, 2026/2027).
Sistema de gestão de alugueres de bicicletas partilhadas de uma Câmara Municipal.

Esta parte do repositório é o vocabulário XML (XML Schema) e a sua validação em BaseX, mais a primeira consulta à base de dados.

## Ficheiros (pasta `basex/`)

| Ficheiro | Para que serve |
|---|---|
| `rede.xsd` | XML Schema com as regras, incluindo 1 aluguer ativo por utilizador |
| `rede.xml` | Documento de exemplo válido (4 freguesias, 7 estações, 40 alugueres) |
| `rede_invalido.xml` | Exemplo que falha a validação (utilizador com 2 alugueres ativos) |
| `validar.xq` | Valida os dois XML contra o XSD |
| `q3_total_alugueres.xq` | Consulta: total de alugueres (ativos e terminados) |

