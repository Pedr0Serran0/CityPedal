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

## Passo a passo

1. Instalar o BaseX (`brew install basex` no Mac) e abrir com `basexgui`. Precisa de Java.
2. Escrever um `rede.xml` pequeno à mão (1 freguesia, 1 estação, 1 aluguer) para perceber a estrutura. Depois alargar para as 4 freguesias.
3. Escrever o `rede.xsd`: primeiro os tipos simples, depois os tipos complexos, por fim o elemento `rede` com os `xs:unique`.
4. Correr `validar.xq` (na mesma pasta dos XML e do XSD). O `rede.xml` deve ficar `valid` e o `rede_invalido.xml` deve ficar `invalid`.
5. Criar a base de dados: `CREATE DB citypedal rede.xml` (ou Database, New).
6. Correr `q3_total_alugueres.xq` no editor do BaseX. Com os dados de exemplo dá 40 alugueres (6 ativos e 34 terminados).
