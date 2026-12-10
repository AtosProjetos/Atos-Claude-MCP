# Atos-Claude-MCP

Plugin **Atos-Claude-MCP** do Claude Code (marketplace `atos-projetos`), distribuído para a organização Atos Projetos no claude.ai.

## O que tem

- `atos-claude-mcp/.mcp.json`: servidor MCP `atos`. Chama o `iniciar-mcp.cmd`, que roda o exe **da versão instalada do add-in** (`%LOCALAPPDATA%\AtosProjetos\Addin\<versao.txt>\mcp-servidor\Atos.Mcp.Servidor.exe`); sem `versao.txt`, cai na pasta fixa `Addin\mcp-servidor\`. O exe não fica aqui: ele vem com o add-in (repo `AtosPlugins`). A pasta fixa só era atualizada com o Claude fechado e ficava presa numa versão antiga (07/12/2026); por isso o plugin não depende mais dela. O `.cmd` não pode escrever nada na saída padrão (é o canal do MCP).
- `atos-claude-mcp/skills/`: skills de **processo** do escritório (nomes e entregas, biblioteca de famílias, criar família, modelar elétrica, modelar hidrossanitário, cotas de espera e níveis, memorial descritivo, normas).
- As skills **técnicas** (uso seguro, scripts, parâmetros da folha) ficam dentro do servidor MCP (`atos_get_skill`), não aqui.

## Como atualizar (sem erro humano)

1. Edite a skill (ou o `.mcp.json`) e faça commit + push na `main`.
2. Pronto: o plugin **não tem número de versão**, então cada commit vira uma versão nova e chega a todos no próximo sync do Claude.

Não acrescente `"version"` no `plugin.json` nem no `marketplace.json`: com versão fixa, ninguém recebe os commits novos.

## Organização (claude.ai)

Organization settings > Plugins e Skills > Marketplaces > adicionar o repositório `AtosProjetos/Atos-Claude-MCP` (precisa da conexão GitHub em "Provedores Git"). Acesso padrão: **Instalado por padrão**.

## Teste local

```powershell
claude plugin validate .\atos-claude-mcp
claude plugin marketplace add AtosProjetos/Atos-Claude-MCP
claude plugin install atos-claude-mcp@atos-projetos
```

O Claude Code recusa marketplace em unidade de rede: para testar uma cópia local, use uma pasta do disco C:, não o G:.
