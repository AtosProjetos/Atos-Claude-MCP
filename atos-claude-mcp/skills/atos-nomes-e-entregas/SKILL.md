---
name: atos-nomes-e-entregas
description: Padrão de nomes de arquivo, versão/revisão e carimbo das folhas da Atos Projetos. Use quando alguém perguntar como nomear um .rvt, PDF, DWG ou IFC de entrega, o que significa -VXX-RYY, ou de onde vêm "Desenhado por" e "Verificado por" no carimbo.
---

# Nomes e entregas (Atos Projetos)

Só vale o que está decidido. O que não está aqui, **pergunte à pessoa; não invente**.

## Nome do arquivo do modelo
- O `.rvt` segue `<AAAAMMXX>.<NN>-<EMP>-<OBRA>-<PROJETO>.rvt`.
- PDF e DWG de entrega mantêm o sufixo `-VXX-RYY` (versão e revisão). RVT e IFC **não** levam esse sufixo.
- Os `.rvt` antigos serão renomeados para esse padrão com a equipe fora do Revit, em dia combinado.

## Quem monta o nome e a pasta da entrega
- O plugin não monta nome nem pasta de entrega: grava em `pasta_empreendimento\pasta\nome_provisorio`; o servidor renomeia para o nome final.

## Carimbo da folha
- Os parâmetros compartilhados `AP_FL_*` alimentam o carimbo; os GUIDs são fixos e nunca mudam.
- "Desenhado por" e "Verificado por" usam os parâmetros **nativos** do Revit (não `AP_FL_AUTOR`, `DESENHISTA`, `REVISOR`, `PROPRIETARIO`).
- `AP_FL` de projeto específico (ex.: `AP_FL_PCI_Classificação`) continuam.
- Os `AP_FL_*` são preenchidos a partir do Sistema Atos no clique de Entregas, não à mão.

## Ainda não definido (diga isso à pessoa)
Significado detalhado de cada campo do nome, regra de numeração de `XX` e `NN`, nomes de pastas além das citadas.
