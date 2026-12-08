---
name: atos-pci-02-arquitetura-e-saidas
description: Etapa 02 do projeto de incêndio (PSCIP/CBMERJ, RJ) da Atos: conferir o modelo da arquitetura e as saídas de emergência pela NT 2-08 (população por ambiente, unidades de passagem, portas, escadas, distâncias máximas) e gerar os pedidos à arquitetura. Use depois da etapa 01 (classificação), sempre que a arquitetura for revisada, ou ao calcular lotação.
---

# PCI 02 · Conferência da arquitetura e saídas de emergência

Entrada: a classificação da etapa 01 (divisões, nº de pavimentos, alturas). Saída: população e saídas por pavimento (bloco de saídas do Quadro Resumo, aba "Saídas por pavimento"), lista de pedidos à arquitetura e itens para a RT decidir.

## Fonte
NT 2-08 (1ª ed. 2019, alterada pela Portaria 1317/2025), em `G:\01 - Templates\02 - Referencias normativas\02 - CBMERJ\02 - Medidas de seguranca\`. Itens usados abaixo foram lidos no PDF. Cite NT + item.

## 1. Conferir o modelo da arquitetura (antes de calcular)
Leia o vínculo da ARQ pelo MCP (ver "Leitura pelo MCP"). Procure:
- pavimento tipo com **ambiente faltando** (compare os pavimentos repetidos sala a sala);
- corredor/circulação **sem ambiente** (a distância e a população dependem dele);
- **esquema de áreas** com valor absurdo;
- portas sem ambiente de um dos lados ("- → -"): ambiente faltando ou porta solta;
- famílias de porta **sem largura preenchida** (leia do nome do tipo e peça correção);
- níveis do modelo diferentes das cotas das pranchas.
Cada achado vira um pedido à arquitetura, com folha/pavimento e o que corrigir.

## 2. População (NT 2-08 5.2 e Anexo A)
- P = área ÷ coeficiente do Anexo A, por ocupação, **arredondado para cima**. Ex.: C = 1 pessoa/3 m²; D-1 = 1/7 m²; F-8 = 1/m²; cozinha e apoio de F-8 (e B, F-6) = 1/7 m² (nota G).
- "Área" é a **área do pavimento** que abriga a população (nota E). Exclua sanitários, corredores e elevadores em D e E; sanitários e elevadores em C e F (5.2.4). Inclua terraços, sacadas e beirais, exceto grupos A, B e H (5.2.3 a).
- Declare a premissa: área útil dos ambientes (Revit) ou área bruta do pavimento. Perto de um limite de UP, recalcule com a bruta.
- Leiaute de assentos fixos pode ser usado (nota L); banco = 1 pessoa por 0,50 m (nota N).

## 3. Larguras e portas (NT 2-08 5.3.1 e 5.3.4)
- N = P ÷ C, arredondado para cima (5.3.1.2); UP = 0,55 m (4.39). C pelo Anexo A (C e D: acessos 100, escadas 60, portas 100; F: 100, 75, 100).
- Escadas e rampas: pelo pavimento de **maior população** (5.3.1.1). Largura mínima 1,20 m (5.3.1.3), medida no ponto mais estreito, sem corrimão (5.4.4).
- Vão de porta (5.3.4.4): 0,80 m (N ≤ 1), 1,10 m (N ≤ 2), 1,50 m em 2 folhas (N ≤ 3), 2,00 m em 2 folhas (N ≤ 4); tolerância de 75 mm para marco (5.3.4.3). Porta corta-fogo: 5.3.4.6.
- Sentido de abertura: no sentido da saída nas rotas e em ambientes com mais de 100 pessoas; no grupo F inclusive no pavimento de descarga (5.3.4.1).
- Porta de correr automática na descarga: só fora do grupo F e com abertura em falha (5.3.4.2). Correr/enrolar na rota: só como porta de segurança, aberta no funcionamento, com termo e placa (5.3.4.11).
- Grupo F: no mínimo duas saídas (5.3.2.7, 5.14); antipânico acima de 200 pessoas (5.3.4.9); circulações de reunião até 500 m² com 2,50 m (5.14.1 b).

## 4. Escadas (NT 2-08 Anexo B, 5.4, 5.5.3)
- Tipo pelo Anexo B (ocupação × nº de pavimentos). Ex.: C, D e F com 2 ou 3 pavimentos = NE (não enclausurada, 5.5.3: largura 1,20 m, lanços retos, patamar a cada 16 degraus, ventilação de 0,40 m²).
- Degraus (5.4.5): altura de 16 a 19 cm; Blondel 63 ≤ 2h + b ≤ 64 cm; diferença de altura entre lanços da mesma escada até 0,5 cm. Lanço de 3 a 16 degraus (5.4.6); patamar de 1,20 m dos dois lados de porta (5.4.8).
- 5.4.1: TRRF de 2 h nos elementos estruturais, corrimão dos dois lados, pé-direito de 2,30 m.
- Duas escadas: distância de 10 m entre as portas (5.3.2.3).

## 5. Distâncias máximas (NT 2-08 5.3.3 e Anexo C)
- Tipo da edificação (α, β, γ, Anexo C obs. D): **pergunte à RT** (concreto e alvenaria com peitoril = γ; pele de vidro ou janela sem peitoril = β).
- γ, grupos C, D, E, F...: piso de descarga 35 m (saída única) / 40 m (mais de uma); **demais pavimentos 35 m em qualquer caso** (detecção ou chuveiros não aumentam).
- Medida do ponto mais distante até a porta da escada ou da edificação (5.3.3.1).
- **Sem leiaute** (5.3.3.3; Anexo C obs. C): distância direta, com limite reduzido em 30%. A NT dá como exemplo escritório de plano aberto e galpão; não isenta por grupo. Se uma sala fechada sem leiaute entra nisso é decisão da RT. O texto diverge ("reduzidas em 30%" no 5.3.3.3, "reduzidas a 30%" na obs. C): registre como "a confirmar".
- "Mais de uma saída" só vale com 10 m entre elas (obs. E).
- Área técnica (obs. F: equipamentos, sem permanência humana, acesso restrito): mede-se **da porta dela**. Depósito comum não é área técnica por definição; enquadrar é decisão da RT. Recinto fechado sem porta não entra na medida. A única outra dispensa é a do 5.3.3.4 (depósito automatizado do grupo J).
- Sala no limite: proponha **leiaute** (mesas nas paredes, centro livre, faixa de 1,20 m até a porta) e meça o percurso real; corredor = menor percurso pelos cantos internos.
- Acima de 2 pavimentos, o número de escadas depende das distâncias (Anexo B obs. C): uma sala acima de 35 m da única escada exige segunda escada ou mudança de planta.

## Leitura pelo MCP (o que funcionou)
`atos_query`, percorrendo o vínculo da ARQ com `ctx.Itens(...)` (o `ctx.Elementos` recusa vínculo até a Story 27.76):
- ambientes por nível (`Room.Area`, nome);
- portas: nível, nome do tipo (largura), `get_FromRoom(fase)`/`get_ToRoom(fase)` na última fase (de/para dá pista do sentido e acha porta de saída: um lado vazio);
- escadas (`Stairs`): níveis, `ActualRiserHeight`, `ActualTreadDepth`, nº de degraus, largura dos lanços (`StairsRun.ActualRunWidth`);
- distância de **triagem**: canto mais distante da sala até a porta dela (reta) + porta da sala até a porta da escada (soma ortogonal). Serve para achar o pior caso, não substitui o percurso desenhado na prancha.
Cuidados: porta "- → -" de ambiente faltando aparece como falsa saída; porta de depósito para área descoberta não é saída; decida se a circulação descoberta é área externa.

## Saídas da etapa
1. Tabela de população por pavimento e ocupação (área, coeficiente, P), com a premissa de área.
2. Tabela de saídas: N e largura exigida x projetada para escadas, acessos e portas (Atende/Não atende).
3. Distância por ambiente crítico, com o limite usado e a forma de medir.
4. Pedidos à arquitetura (achados do item 1 e não conformidades), numerados.
5. Itens para a RT decidir (tipo α/β/γ, leitura sem leiaute, lotação declarada).

## Armadilhas
- Pavimento tipo com ambiente faltando derruba a conferência daquele pavimento: use o pavimento completo e peça a correção.
- Restaurante sem porta própria: confira na planta por onde ele sai (salão contínuo com outra loja usa as portas dela; aí valem as regras do grupo F para essas portas).
- Lanço do térreo com espelho diferente dos demais: confira Blondel e a diferença de 0,5 cm.
- Segunda escada externa proposta para resolver distância: confira (1) se o **patamar no nível de cada pavimento** fica na frente de qual ambiente (o percurso só existe se há porta até ele, sem atravessar outra sala; leia o caminho do lanço com `StairsRun.GetStairsPath()`); (2) NT 2-08 5.5.2.1: PCF 90 no acesso, parede TRRF 120 entre escada e fachada, abertura desprotegida a 3 m (H ≤ 12 m) ou 16 m, separação NT 2-17, TRRF 120; (3) espelho de cada lance com pé-direito diferente entre pavimentos (16 a 19 cm, Blondel e diferença de 0,5 cm entre lanços).
- Lotação maior que a capacidade das saídas: lotação declarada com termo do proprietário só com decisão da RT (a NT 2-08 não a prevê para todos os grupos).
