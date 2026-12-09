---
name: atos-modelar-hidrossanitario
description: Regras práticas da Atos Projetos para modelar água fria/quente, esgoto, ventilação e pluvial no Revit (inclinações, ventilação, ângulos, junção em Y, menos conexões, esperas na face da parede). Use ao planejar, modelar ou revisar o hidrossanitário.
---

# Modelar hidrossanitário no Revit (processo Atos)

Esta skill é só **processo**. Uso técnico do MCP vem de `atos_get_skill`. Norma e valores: ver `atos-normas-e-confirmacao`. **Todo número abaixo é "indicado"** (fonte secundária), não confirmado: use como ponto de partida e diga **a confirmar pela RT** (conferir edição vigente da NBR 8160 e da NBR 5626). Não reproduza texto de norma; cite número, ano e item. Cálculo hidráulico (pressão, perdas, simultaneidade) é à parte: se não feito, registre como **pendente**; bitola adotada não é dimensionada.

## 0. Antes de começar
- Projeto novo: arquitetura vinculada com posicionamento conferido (transformação do vínculo). Correção: use o projeto existente, sem duplicar rede.
- Reaproveite tubos, conexões e caixas do projeto; confira **conectores reais** e preferências de roteamento (bitola e ângulo aceitos). Peça funcional não vira linha ou desenho ilustrativo. Faltou componente: mostre a lacuna e siga com o que valida; família nova: `atos-criar-familia`.
- Ligações externas (frente, calçada, cota da concessionária): **pergunte**; sem dado, deixe **espera identificada** com cota adotada.
- Ordem sugerida: água fria, depois esgoto e ventilação, depois pluvial independente; água quente se pedida.
- Gravação sempre em cópia, com dry-run, confirmação e um Ctrl+Z.

## 1. Inclinações e ventilação (valores indicados, a confirmar)
| Item | Valor indicado | Origem |
|---|---|---|
| Esgoto horizontal, DN até 75 | 2% mínimo | NBR 8160 (item de declividade) |
| Esgoto horizontal, DN 100 ou mais | 1% mínimo | idem |
| Subcoletor e coletor predial | máximo 5% | NBR 8160 |
| Ventilação | aclive mínimo de 1% de volta ao esgoto | NBR 8160 |
| Distância desconector a ventilação | DN 40: 1,00 m · DN 50: 1,20 m · DN 75: 1,80 m · DN 100: 2,40 m | NBR 8160, tabela de distâncias |
- Diferencie valor **adotado** de **mínimo recomendado**.
- Mediva distância de ventilação **ao longo do percurso**, não em linha reta. Confira também inserção, proteção do fecho hídrico, dimensionamento e terminação acima da cobertura.
- Depois de conectar, **leia a propriedade Inclinação** em todos os trechos e o sentido do escoamento pelos extremos.

## 2. Ângulos
- **Esgoto com caimento:** mudança de direção em planta com peças de até 45°. Transição horizontal-vertical pode usar peça maior conforme a função; confira o ângulo **real** da família (nome de peça não prova ângulo).
- **Água fria/quente sem inclinação:** joelho de 90° é aceito. Compare 1 joelho de 90° com 2 de 45° e prefira o que poupa tubo e conexão, respeitando encaixe e interferência. Não aplique a regra do esgoto à água. Auditoria **não** marca joelho 90° de água como erro.
- Dois joelhos de 45° seguidos: unidos pelos conectores se a família permitir; se precisar de tubo, o menor trecho que mantenha encaixe e caimento. Vértices pelo **recuo real** das peças.

## 3. Esgoto
- **Junção em Y** (45°) nas entradas de ramais no coletor, inclusive descida chegando ao horizontal; ramal orientado no sentido do escoamento. Chegada com mudança de direção: Y + joelho de 45°. Em família tê/junção configurável, confira o ângulo pelos conectores.
- **Menos conexões:** compare alternativas (percurso curto, alinhamento direto com o coletor, mover a junção) pelo **nº de peças e comprimento**, sem perder caimento, acesso e compatibilização. Registre conexões e comprimento **antes e depois**.
- Saída de caixa ao coletor e ramal ponto-caixa: compare ligação direta com percursos curtos até um Y; desvio só para obstáculo ou cota real. Alinhar a caixa ao eixo da descida (ou mover a caixa ao longo do coletor) antes de criar diagonais.
- Embuta prumadas; horizontais sob o piso ou em espaço técnico; grelha e boca na face acabada onde o ponto for acessível.

## 4. Esperas e pontos
- Ramais terminam em **espera na face acabada da parede** ou na cota do piso. Deixe o conector livre (posição e direção conferidas); **não conecte à louça**, salvo pedido.
- Ponto de esgoto de lavatório/pia: prumada dentro da parede até a altura do ponto, **joelho terminal** com a boca voltada ao ambiente e alinhada à face acabada, em planta e corte. Conector MEP pode estar recuado (bolsa): confira. O corpo cabe na parede?
- Água fria em banheiro: compare descida comum (lavatório + bacia) com descidas independentes; idem chuveiro alimentado pelo ramal baixo existente. Escolha o menor percurso viável (acesso ao registro, cotas, pressão, interferências); sem ida e volta à toa.
- Alturas de ponto: do projeto ou **a confirmar**.

## 5. Conferir e entregar
- **Continuidade** pelo grafo de conectores até origem/destino, com lista explícita de extremidades intencionais; ponta solta escondida não é espera.
- **Interferência por volume** (tubo, conexão, caixa, grelha, tampa, peças aninhadas), não só pelo eixo. `ConnectTo` não prova encaixe: confira coincidência, eixos opostos, diâmetros e espaço de montagem. Falha de leitura geométrica = **pendente**.
- Diferencie passagem planejada em parede/piso de conflito com estrutura, portas, janelas, tampas e outras redes.
- Correção: preserve IDs (tags e cotas); desconecte, ajuste e reconecte na mesma transação, com dry-run.
- Relate: esperas e cotas provisórias, normas/itens usados, cálculo pendente, o que não foi verificado. Nome de arquivo: `atos-nomes-e-entregas`; memorial: `atos-memorial-descritivo`.

## O que o add-in já cobre (Fluidos, aba Atos DEV, stories 5.3 a 5.7: Draft; teste da dona pendente)
Alinhar ramais, conectar ramais (com verificação e desfazer em falha silenciosa) e auto-conectar com cotovelo + tê. **Sem** roteamento com obstáculos e **sem** cálculo. Se o botão não existir na versão instalada, diga e entregue o passo manual.
