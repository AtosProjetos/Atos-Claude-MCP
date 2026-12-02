---
name: atos-biblioteca-familias
description: Regras da Biblioteca Atos de famílias e itens (onde fica, etiquetas, "Não utilizar", miniaturas, o que é JSON e o que é .rvt enxuto). Use ao orientar alguém sobre exportar, etiquetar, curar ou buscar famílias e itens da Biblioteca.
---

# Biblioteca Atos

- Pasta no servidor: `\servidor\Data\01 - Templates\01 - Biblioteca Atos` (nome definitivo para a empresa toda; antes era `01 - BLOCOS_ATOS`).
- Exportar Famílias grava o `.rfa` e cria o item no catálogo com **setor, projeto e etiquetas**, mais uma miniatura 3D automática (`<nome>.previa.png`). Não exporte famílias de teste, com nome provisório ou sem versão.
- Conjuntos de famílias reúnem as famílias que têm **uma etiqueta exata** (sem diferença de maiúscula ou acento).
- Etiqueta nova só **coordenador ou acima** cria/edita.
- **"Não utilizar"**: a família some da busca, ninguém a vê na janela e fica fora dos conjuntos. Marca-se com a etiqueta de qualidade "Não utilizar" (coordenador+) ou com `NAOUTILIZAR` no nome.
- Mecanismo por tipo de item: **simples = JSON** (modelos de vista, filtros, tabelas, estilos de linha, sistemas de tubo e eletroduto); **complexo = `.rvt` enxuto** (detalhes, legendas, materiais, tipos de parede/piso/forro, hachuras, grupos).
- Conflito de nome ao carregar: igual = pula sem perguntar; diferente = pergunta substituir ou pular (padrão: pular).
- Exportação de IFC/DWG/PDF não é item da Biblioteca (é do fluxo Entregas/Gerar Revisão).
- Antes de popular a Biblioteca, faça backup da pasta inteira.
