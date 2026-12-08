---
name: atos-pci-01-classificacao
description: Etapa 01 do projeto de incêndio (PSCIP/CBMERJ, RJ) da Atos: classificar a edificação (grupo/divisão, risco, pavimentos, altura, ATC) e listar as medidas de segurança e os projetos exigidos pelo COSCIP. Use ao iniciar qualquer PCI, ao conferir uma classificação ou quando a arquitetura mudar uso, área ou número de pavimentos.
---

# PCI 01 · Classificação da edificação e medidas exigidas

Primeira etapa do PCI. O resultado alimenta todas as outras (saídas, hidrantes, extintores...) e o bloco de identificação do Quadro Resumo (a etapa 03 só confere e consolida).

## Etapas do PCI (uma skill cada)
01 classificação e medidas exigidas · 02 conferência da arquitetura (saídas, NT 2-08, população) · 03 Quadro Resumo (cada etapa preenche o seu bloco; a 03 consolida e confere) · 04 hidrantes, RTI e CMI · 05 extintores · 06 iluminação de emergência · 07 sinalização · 08 alarme e detecção · 09 gás e riscos específicos (NT 3-01, 3-02, 3-03) · 10 estrutura (TRRF), compartimentação e acesso de viaturas · 11 CMAR, controle de materiais de acabamento (NT 2-20) · 12 memorial, pranchas e entrega.

## Fontes (vigência conferida em 08/12/2026 no site do CBMERJ)
Pasta: `G:\01 - Templates\02 - Referencias normativas\02 - CBMERJ\`.
- COSCIP (Decreto RJ 42/2018, compilado): Art. 9º (ocupação múltipla), Art. 11 (o que conta como pavimento), Art. 13 (altura), Anexo II (grupos e divisões), Anexo III (tabelas de exigências).
- NT 1-04 (1ª ed. 2019): risco por divisão no Anexo B; regras de ajuste nos itens 5.5 a 5.16.
- Pesquisa já feita, com item e página: `Plugins/docs/research/2026-11-02-pci-quadro-resumo-nts/A-classificacao-coscip.md`.
Cite número da NT + item. Item ou valor só entra depois de lido no PDF (ver `atos-normas-e-confirmacao`).

## Entradas
1. **Uso de cada ambiente/pavimento** (do arquiteto ou do cliente). Pergunte quando o nome não define a divisão (ex.: "sala comercial" pode ser D-1 escritório ou C-1 loja).
2. **Áreas**: ambientes e pisos do modelo da arquitetura (vínculo), por nível.
3. **Níveis**: cota do logradouro e do teto do último pavimento habitável.
4. **Riscos específicos**: cozinha profissional, gás (GLP/GN), gerador, subestação, depósito de inflamáveis.

## Passos
1. **Divisão por ocupação** (COSCIP Anexo II; NT 1-04 Anexo B confirma exemplos, ex.: "padaria e confeitaria" = C-1; restaurante = F-8; escritório = D-1).
2. **Ocupação múltipla** (COSCIP Art. 9º, parágrafo único): as exigências se **somam**; o dimensionamento pode ser por ocupação. Para risco, NT 1-04 item 5.15 manda considerar o de maior risco.
3. **Risco** pela NT 1-04 Anexo B (Pequeno, Médio 1, Médio 2, Grande), com os ajustes dos itens 5.9 a 5.14.
4. **Pavimentos** (COSCIP Art. 11): mezaninos, jiraus, sobrelojas e subsolo contam; **não contam** pavimento só de casa de máquinas, barrilete ou reservatório (§1º I) e mezanino que atenda ao §1º II a IV.
5. **Altura** (COSCIP Art. 13): do logradouro (o acesso mais desfavorável) ao **teto** do último pavimento habitável. A NT 2-19 usa outra altura (até o **piso** do último pavimento): guarde as duas.
6. **ATC**: some a área construída de todos os pavimentos. Com o vínculo, use a área das lajes estruturais por nível (bruta) e confira com o quadro de áreas da prefeitura; a soma dos ambientes é área útil e sai menor.
7. **Tabela do Anexo III**: Tabela 2 se ATC ≤ 900 m² **e** até 2 pavimentos; senão, uma tabela por grupo (7 = C, 8 = D, 12 = F-5/F-8/F-11...). Escolha a coluna pelo número de pavimentos e pela altura e leia **todas** as observações específicas (limiares de ATC 600/900/1.500 m², tipo de escada, elevador de emergência).
8. **Medidas exigidas** = união das colunas de cada ocupação. Liste também as que **não** são exigidas, com o motivo (vai para o memorial).
9. **Riscos específicos fora das tabelas** (COSCIP Art. 15 §3º): NT 3-01 cozinha, NT 3-02 gás, NT 3-03 gerador, NT 3-04 subestação; SPDA (NT 2-12) e brigada não estão nas tabelas: verificar na NT própria.

## Leitura pelo MCP Atos (o que funcionou)
- Os ambientes e áreas ficam no **vínculo da arquitetura**. Em `atos_query`, percorra vínculos e elementos do vínculo com `ctx.Itens(lista)`; `ctx.Elementos(...)` recusa vínculo (correção em andamento no Épico 027).
- Script base: para cada `RevitLinkInstance`, `GetLinkDocument()`; ambientes (`OST_Rooms`, `Room.Area`, `Room.Level`) somados por nível; pisos (`OST_Floors`, `HOST_AREA_COMPUTED`, nível e tipo) somados por nível. Converta pés² para m² com o fator 0,09290304.
- Confira o modelo antes de confiar: ambiente faltando num pavimento tipo, esquema de áreas com valor absurdo ou nível sem ambientes são achados da etapa 02 (conferência da arquitetura).

## Saídas
- Tabela de classificação: divisões, risco, nº de pavimentos, as duas alturas, ATC (com a fonte de cada número).
- Lista de medidas exigidas e não exigidas, com tabela/coluna/observação do COSCIP.
- Lista de riscos específicos a confirmar com o cliente.
- Bloco de identificação/classificação do Quadro Resumo.

## Armadilhas
- ATC perto de um limiar (600, 900, 1.500 m²): use área bruta e confirme no quadro de áreas oficial antes de dispensar uma medida.
- Arquitetura antiga ("superados") pode ter outro uso: confirme a revisão vigente.
- Mezanino: confira as condições do Art. 11 §1º II antes de não contá-lo.
- Duas alturas diferentes (COSCIP x NT 2-19): já mudaram o TRRF num projeto.
