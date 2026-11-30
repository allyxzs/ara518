<div align="center">
  <img src="public/assets/ara-518-logo.png" width="230" alt="ARA 518 logo">
  <h1>ARA 518 · World Builder Agent</h1>
  <p><strong>Crie mundos vivos. Preserve tudo o que acontece neles.</strong></p>
  <p>
    <img src="https://img.shields.io/badge/status-prot%C3%B3tipo%20funcional-9b8bea?style=flat-square" alt="Status: protótipo funcional">
    <img src="https://img.shields.io/badge/offline-core-50c99b?style=flat-square" alt="Core offline">
    <img src="https://img.shields.io/badge/sem%20depend%C3%AAncias%20externas-ativo-5fc8d9?style=flat-square" alt="Sem dependências externas">
  </p>
</div>

---

## Um mundo que se lembra

Descreva um cenário e explore um grafo de locais, NPCs, missões e relações. O agente consulta fatos persistentes antes de responder. Quando uma ação muda o mundo, suas missões e respostas passam a respeitar essa mudança.

<div align="center">
  <img src="docs/ara-518-dashboard.png" alt="Prévia do painel ARA 518 com mapa do mundo e consulta de consistência" width="100%">
  <br><sub>Painel de criação, grafo do mundo e consulta à memória.</sub>
</div>

## O ciclo de consistência

1. **Descreva** um mundo no campo de criação.
2. **Explore** o grafo de lugares, personagens e missões conectadas.
3. **Pergunte** ao agente. Ele consulta fatos armazenados antes de responder e admite quando não tem evidência.
4. **Mude o mundo.** No nó Ponte Vesper, escolha “Destruir a ponte”. O estado, o registro de fatos e a missão seguinte são atualizados.
5. **Pergunte de novo.** A resposta reconhece a travessia bloqueada e sugere alternativas coerentes.

A demonstração funciona sem API key. O estado do mundo fica salvo no navegador. A geração inicial combina templates e regras locais; conectar um LLM é uma extensão futura, mantendo a memória como fonte de verdade.

## O que está incluído

- Grafo SVG interativo com locais, NPCs, missões, relações, zoom e detalhes dos nós.
- Agente local com consulta à memória, resposta baseada em fatos e fallback explícito para informação ausente.
- Consequências persistentes: a Ponte Vesper pode ser destruída; fatos, rotas e missão posterior acompanham a mudança.
- Geração procedural a partir de uma descrição em português.
- Exportação de mundo em JSON versionado (`ara518.world.v1`).
- Adaptador de importação para Godot 4 em `godot/world_importer.gd`.
- Interface responsiva, armazenamento local e dados de demonstração.

## Prévia

![Demonstração do painel](docs/ara-518-demo.gif)

[Ver captura do painel em PNG](docs/ara-518-dashboard.png) · [Abrir exemplo exportado após a missão 2](examples/neon-vale-after-mission-2.json)

## Estrutura de exportação

O arquivo exportado reúne metadados do mundo, nós e arestas do grafo, missões, fatos e histórico de eventos. Posições dos nós são úteis para editores e ferramentas; a aplicação de jogo pode usar os identificadores e relações como fonte de lógica.

```json
{
  "schema": "ara518.world.v1",
  "world": { "name": "Neon Vale", "theme": "Cyberpunk · chuva ácida" },
  "graph": {
    "nodes": [{ "id": "n3", "type": "place", "name": "Ponte Vesper", "status": "destroyed" }],
    "edges": [{ "from": "n1", "to": "n3", "label": "rota comercial" }]
  },
  "missions": [],
  "facts": [],
  "events": []
}
```

## Rodar localmente

Requer Python 3. Inicie um servidor estático na pasta do projeto e abra `http://localhost:8000` no navegador. Não há etapa de compilação nem instalação de pacotes.

```bash
python -m http.server 8000
```

## Arquitetura

```text
Descrição do jogador
        ↓
Geração procedural ──→ Grafo de mundo
                           ↓
Pergunta → Consulta de memória → Resposta fundamentada
                           ↓
Ação de jogo → Atualização do estado → Fatos e missões coerentes
                           ↓
                      Exportação JSON → Godot
```

**Limites atuais:** geração baseada em regras e templates; sem interpretação por LLM. A persistência usa `localStorage`, então cada navegador mantém seu próprio mundo. O adaptador Godot é um exemplo de leitura do JSON, não um plugin instalado na engine.

## Arquivos

```text
src/app.js                 Estado, geração, agente local e exportação
src/styles.css             Interface responsiva
public/assets/             Logo ARA 518
examples/                  Mundo demonstrativo exportado
godot/world_importer.gd    Adaptador de leitura para Godot 4
docs/                      Captura e demonstração animada
```

<div align="center"><sub>ARA 518 · World Builder Agent — um mundo coerente começa com uma memória confiável.</sub></div>
