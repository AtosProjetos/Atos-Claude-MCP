---
name: atos-memorial-descritivo
description: Estrutura e regras dos memoriais descritivos da Atos Projetos (água fria/quente, esgoto, pluvial, elétrico, incêndio e pânico). Use ao redigir, revisar ou planejar um memorial descritivo, mesmo sem o Revit aberto.
---

# Memorial descritivo (Atos Projetos)

Modelos por tipo: água fria e quente, esgoto e ventilação, pluviais, elétrico de baixa tensão, incêndio e pânico (COSCIP + NTs do CBMERJ). O texto da Atos vai sobre o papel timbrado; o título é `MEMORIAL DESCRITIVO – <disciplina>`.

## Esqueleto (de todos os tipos)
1. Capa: cliente, título, projeto, mês/ano, versão.
2. Cabeçalho de página: `<disciplina> – Memorial descritivo | <projeto> | página n/N`. O timbrado já numera: não duplicar.
3. Corpo numerado, separando **dados de projeto, critérios, cálculo e resultado**.
4. Fecho: local, data, nome da RT, título, registro (CREA/CAU), empresa, assinatura.

## Origem de cada trecho
Marque cada seção: **automático** (vem do modelo/Project Information), **fixo** (texto padrão aprovado pela RT), **manual** (a RT digita), **cálculo** (nunca invente valor; importe o resultado da ferramenta de cálculo) e **a confirmar**.

## Regras
- Dados da empresa vêm do rodapé do timbrado; não repita no corpo.
- Faça as conversões de unidade por cálculo, não por digitação (o memorial de referência tinha m³/s e L/s inconsistentes).
- Lacuna manual ou dúvida normativa deve ficar visível (`[[PREENCHER: ...]]`, `[[A CONFIRMAR PELO RESPONSÁVEL TÉCNICO: ...]]`); memorial com lacuna não vai ao cliente.
- Detecção e alarme de incêndio no CBMERJ: NT 2-07 (a NT 2-02 é de hidrantes).
- Memória de cálculo: o CBMERJ pede que o memorial a contenha (NT 1-01, item 5.3.13).
- Nome de arquivo de memorial (padrão observado): `<codigo>-<SIGLA>-V<versao>-R<revisao>-Memorial.pdf`. Siglas **propostas**, ainda não confirmadas: AFQ, ESG, PLU, ELE, PCI.
