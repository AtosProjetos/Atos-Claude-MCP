---
name: atos-cotas-de-espera-e-niveis
description: Receita para cotar a espera de armadura (ponta da barra até o nível) e ajustar a extensão 2D dos níveis numa vista, em detalhamento de pilares. Use ao detalhar pilares ou armadura em corte/elevação e precisar dessas duas tarefas.
---

# Cotas de espera e extensão dos níveis (processo Atos)

Esta skill é só **receita**. Uso técnico do MCP e do motor de script vem de `atos_get_skill`. **Nada aqui foi testado no Revit ainda.** Cada passo marcado **[a provar no Revit]** é desenho de pesquisa (documentação da API do Revit), não resultado. Rode sempre em **simulação** primeiro e grave só depois da confirmação (um Ctrl+Z).

## 1. Cota de espera (ponta da barra até o nível)

Serve para o 75, 96 ou 111 cm entre a ponta da barra de espera e o nível, numa vista de pilar em corte ou elevação.

1. Vista ativa em **corte ou elevação**. Peça ao usuário as barras (seleção) e o **nome do nível** alvo.
2. Segmento da barra: `rebar.GetCenterlineCurves(false, true, true, MultiplanarOption.IncludeOnlyPlanarCurves, 0)`. Precisa dar **uma única `Line`**. Barra com gancho ou vários segmentos: pare e avise, não adivinhe.
3. Referência da ponta: `rebar.get_Geometry(new Options { View = vista, ComputeReferences = true, IncludeNonVisibleObjects = true })`. Entre as `Line` com `Reference` não nula, use a **perpendicular à barra e que passa pela ponta** (projeção da ponta sobre ela = 0). Ignore `Solid`. **[a provar no Revit]**
4. Referência do nível: `new Reference(level)`. **Não** use a curva do nível (é de superfície).
5. `doc.Create.NewDimension(vista, linhaDaCota, refArray)`, dentro de `ctx.Run`. A linha da cota deve estar **no plano da vista** e na vertical (use `CreateOffset` do segmento para afastá-la); senão: "The direction of dimension is invalid".
6. Confira o valor lido da cota contra o esperado (75, 96, 111). Diferente: não grave, mostre.

### Se não aparecer a referência da ponta (planos B, nesta ordem)
- **B1.** Ligar a barra como visível/"unobscured" na vista (`Rebar.SetUnobscuredInView`) e repetir o passo 3. **[a provar no Revit]**
- **B2.** Criar um **plano de referência** na altura da ponta e cotar do nível até ele. A cota fica associada ao plano, **não à barra**; o plano polui o modelo, então avise e ofereça apagá-lo depois (a cota some junto). **[a provar no Revit]**
- **B3.** `TextNote` com o valor calculado. **Sem associação**: só como último recurso, avisando que não acompanha mudança.
- Não use curva de detalhe ou de modelo criada na hora como referência: falha com "direction invalid" (relato da comunidade).

## 2. Extensão 2D dos níveis numa vista

Serve para encurtar a linha do nível numa vista (ex.: P17 COB., P27 2PAV) sem mexer nas outras.

1. Para cada extremo (`DatumEnds.End0` e `End1`): `nivel.GetDatumExtentTypeInView(extremo, vista)`. Se for `Model`, `nivel.SetDatumExtentType(extremo, vista, DatumExtentType.ViewSpecific)`.
2. Curva atual: `nivel.GetCurvesInView(DatumExtentType.ViewSpecific, vista)` (use a primeira).
3. Nova curva: uma `Line` **sobre a mesma reta** da original, trocando só os extremos (por exemplo, alinhados ao recorte da vista de origem, medidos **ao longo da linha**). `nivel.SetCurveInView(DatumExtentType.ViewSpecific, vista, novaLinha)`.
4. Antes, `nivel.IsCurveValidInView(DatumExtentType.ViewSpecific, vista, novaLinha)`.

Regras e erros esperados (doc da API):
- O nível tem de estar **visível na vista**.
- A curva tem de ser **limitada e coincidir com a original**. Linha **deslocada** para o lado (erro de conta de deslocamento) é **recusada**: corrija a conta, não force.
- Ler só `Model` costuma dar a impressão de que "a vista não expõe a extensão"; leia e grave como `ViewSpecific`. **[a provar no Revit]**

## 3. Regras de segurança do processo
- Simulação primeiro, depois uma gravação confirmada. Nada salva sozinho.
- Relate quantas cotas foram criadas e quantas ficaram **sem referência** (com o plano B usado), sem caminhos nem valores sensíveis.
- Se o passo 3 da seção 1 e o ajuste da seção 2 funcionarem, avise a equipe para registrar o resultado aqui e tirar as marcas **[a provar no Revit]**.

Fontes: documentação da API do Revit (`DatumPlane.SetCurveInView`, `GetCurvesInView`, `SetDatumExtentType`) e fórum Autodesk "Create dimension line for rebar".
