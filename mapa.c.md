# Mapa completo das bases vRP

Resumo: inventário e cruzamento entre as duas bases encontradas em:
- Base A: `base antiga\big\server-data\resources`
- Base B: `base antiga\UnityVrpex\Base\resources`

**Objetivo**: identificar o que é realmente "core" (não scripts isolados) para uma base vRP funcionar — DB/driver, gerenciamento de sessão, players, grupos/permissões, spawn, VOIP — e cruzar diferenças/semelhanças, além de apontar melhorias de qualidade, performance e segurança.

**1) Visão geral e inventário rápido**
- Base A (big): diretórios notáveis em [big/server-data/resources](big/server-data/resources): `GHMattiMySQL`, `[vrp]`, `ld_smartbank`, `mysql-async` (compat libs), entre muitos módulos vRP como `vrp_player`, `vrp_inventory`, `vrp_homes`, etc.
- Base B (UnityVrpex): diretórios em [UnityVrpex/Base/resources](UnityVrpex/Base/resources): `oxmysql`, `vrp_oxmysql`, `[vRP]` (contém `vrp` core).

**2) Componentes core identificados (com exemplos de arquivos)**
- vRP core: implementado em `vrp/base.lua` — contém registro de DB driver, prepared queries, APIs centrais (ex.: `vRP.prepare`, `vRP.query`, `vRP.execute`, `vRP.getUserIdByIdentifiers`).
	- Ex.: [big vrp base.lua](base antiga/big/server-data/resources/[vrp]/vrp/base.lua) e [Unity vrp base.lua](base antiga/UnityVrpex/Base/resources/[vRP]/vrp/base.lua)
- Configuração DB/driver: `cfg/base.lua` (define `cfg.db.driver` e credenciais). Ex.:
	- Base A: driver `ghmattimysql` — [big cfg/base.lua](base antiga/big/server-data/resources/[vrp]/vrp/cfg/base.lua)
	- Base B: driver `oxmysql` — [Unity cfg/base.lua](base antiga/UnityVrpex/Base/resources/[vRP]/vrp/cfg/base.lua)
- Drivers SQL: recursos `GHMattiMySQL`, `vrp_ghmattimysql`, `oxmysql` e em alguns lugares `mysql-async` shims.
	- Base A inclui `GHMattiMySQL` (binários) e adaptador `vrp_ghmattimysql` (registra driver `ghmattimysql`).
	- Base B usa `oxmysql` e `vrp` configurado para `oxmysql`.
- Módulos vRP essenciais: `identity`, `inventory`, `money`, `player_state`, `group` (controle de grupos/perfis), `map`, `gui` — encontrados em `vrp/modules` de ambas as bases.
- Session/Servidor/FiveM infra:
	- `sessionmanager`, `spawnmanager` (garantidos em `server.cfg` da Base A).
	- VOIP: Base A referencia `mumble-voip` / tokovoip em `server.cfg` (VOIP é infra imutável para jogabilidade).

**3) Como o SQL é usado e diferenças (oxmysql vs ghmattimysql)**
- Padrão vRP: `base.lua` registra DB drivers e expõe `vRP.prepare` + `vRP.query` para módulos. O core não depende de um driver específico: ele chama `vRP.registerDBDriver(name,on_init,on_prepare,on_query)` e usa `config.db.driver`.
- ghmattimysql (Base A): oferece API síncrona/assíncrona via `GHMattiMySQL`/exports; adaptador `vrp_ghmattimysql/init.lua` mostra mapeamento de prepared queries e chamadas `API:QueryAsync`.
- oxmysql (Base B): mais moderno, compatível com prepared statements e melhor manutenção; `cfg/base.lua` aponta `driver = "oxmysql"` e o core usa esse driver via `module()`.
- mysql-async: presente como compatibilidade em alguns scripts (lib de compatilidade usada por plugins legados).

Impacto prático:
- oxmysql tende a ser mais bem mantido e performático em versões recentes do FiveM. ghmattimysql ainda funciona (e é usado quando há binários e adaptadores), mas exige manter binários e DLLs (maior superfície de manutenção).

**4) Cruzamento e motivos das coincidências**
- Ambos os projetos mantêm o mesmo layout `vrp/` com `base.lua`, `cfg/`, `modules/` — padrão do vRP original.
- Diferença principal: driver DB. Isso explica presença de `GHMattiMySQL` binário em Base A e `oxmysql` em Base B. Ambos servem mesma responsabilidade (acesso ao DB), apenas implementações diferentes.
- Módulos compartilhados (`identity`, `group`, `inventory`) mostram compatibilidade de lógica entre as duas bases — muitas customizações são apenas recursos sobrepostos (skins, lojas, huds).

**5) Segurança, otimização e melhorias (observações e recomendações)**
- Preferir `oxmysql` quando possível: manutenção e performance melhores; reduz dependências de binários (menos atualizações manuais). Migrar queries preparadas e adaptadores para `oxmysql` facilita upgrades.
- Evitar exposição de credenciais em repositórios; usar arquivos de configuração fora do repositório ou variáveis de ambiente no deploy. Atualmente `cfg/base.lua` contém `user = "root"`/`password = ""` — ajustar para ambiente seguro.
- Prepared statements: manter o uso de `vRP.prepare` e `vRP.query` como padrão (já adotado) — isso ajuda evitar SQL injection e melhora caching de queries.
- Reduzir recursos duplicados e dependências legadas (`mysql-async` + `GHMattiMySQL` + `oxmysql` ao mesmo tempo) — escolha um driver e padronize para reduzir superfície de erro.
- VOIP e sessionmanager: garantir versões e configurações compatíveis com Cfx.re/FiveM; use `mumble-voip` ou `tokovoip` estáveis e documente configurações de portas/keys.
- Otimização: revisar queries frequentes (login, get/set user data) para adicionar índices nas colunas usadas em WHERE (ex.: `vrp_user_ids.identifier`, `vrp_users.id`) e evitar SELECTs amplos no join crítico.

**6) Pontos específicos e referências rápidas (onde olhar)**
- Driver/config DB:
	- Base A: [base antiga/big/server-data/resources/[vrp]/vrp/cfg/base.lua](base antiga/big/server-data/resources/[vrp]/vrp/cfg/base.lua)
	- Adaptador: [base antiga/big/server-data/resources/[vrp]/vrp_ghmattimysql/init.lua](base antiga/big/server-data/resources/[vrp]/vrp_ghmattimysql/init.lua)
	- Binários: [base antiga/big/server-data/resources/GHMattiMySQL](base antiga/big/server-data/resources/GHMattiMySQL)
	- Base B: [base antiga/UnityVrpex/Base/resources/[vRP]/vrp/cfg/base.lua](base antiga/UnityVrpex/Base/resources/[vRP]/vrp/cfg/base.lua)
	- oxmysql: [base antiga/UnityVrpex/Base/resources/oxmysql](base antiga/UnityVrpex/Base/resources/oxmysql)
- vRP core:
	- [vrp/base.lua (ambas)](base antiga/big/server-data/resources/[vrp]/vrp/base.lua) — registro de drivers, prepared queries, eventos de login/leave.
	- Módulos comuns: `modules/group.lua`, `modules/inventory.lua`, `modules/identity.lua`, `modules/money.lua` (em `vrp/modules`).
- Server infra: [big/server-data/server.cfg](big/server-data/server.cfg) contém `ensure spawnmanager`, `ensure sessionmanager`, `ensure mumble-voip`/`tokovoip`.

===================== Super Base ==========================

**SUPER BASE (design otimizado)**

Objetivo: criar uma versão "super" da base vRP que mantenha 100% da semântica e nomenclatura vRP, continue compatível com scripts externos padrão vRP, e use o melhor das duas bases encontradas — porém enxuta, segura, resiliente e otimizada por padrão.

Principles (princípios arquiteturais):
- Compatibilidade: manter `vRP`, `vRP.prepare`, `vRP.query`, nomes de módulos e `modules/*` intactos.
- Driver único: padrão `oxmysql` (driver recomendado). Fornecer um wrapper de compatibilidade que exponha a API esperada por `vrp_ghmattimysql`/`mysql-async` enquanto a migração é feita.
- Single responsibility: separar responsabilidades em arquivos/pastas claras sem alterar nomes públicos: `core/vrp`, `core/session`, `core/spawn`, `core/voip`, `drivers/oxmysql`.
- Server-first: lógica crítica (autenticação, modificações persistentes, validação de economia, grupos/permissoes) sempre server-side. Client apenas interface e cache temporário.
- Batching e debounce: agrupar gravações no SQL em lots transacionais para reduzir contenção I/O.
- Safety: prepared statements, validação server-side, rate-limiting, per-user lock para evitar concorrência negativa.
- Observability: logs estruturados (rotas de webhook ou arquivos), métricas básicas (queries lentas, filas de gravação).

Estrutura proposta (resources):

resources/
- [vRP]/
	- vrp/
		- base.lua            # vRP core (mantido)
		- cfg/
			- base.lua          # cfg.db.driver = "oxmysql"
			- prepared_queries.lua
		- modules/            # módulos (identity, group, inventory...)
		- lib/
		- server/             # novos splits server-only (apenas lógica sensível)
			- auth.lua
			- persistence.lua   # batching, queues, validators
			- session.lua       # server-side sessionmanager glue
			- spawn.lua         # spawnmanager glue
		- client/             # client-light (UI, controles leves)
			- ui_* .lua
	- drivers/
		- oxmysql/            # driver instalado/maintido
		- compatibility.lua   # wrapper para ghmattimysql/mysql-async (apenas adaptador)
	- voip/
		- mumble-voip/        # garantir versão estável/compat

Fluxo de persistência (padrão fortificado):
1) Operação do cliente (ex: pagar, trocar item): cliente atualiza apenas cache local `vRP.user_tmp_tables[user_id]` e dispara evento `client:queue_change` para o server.
2) Timeout mínimo/espera: cliente espera resposta de confirmação local por `~2000ms` para ações que tentem tocar o SQL diretamente; se exceder, reprova local e solicita re-sincronização.
3) Server-side: recebe `client:queue_change`, valida (sanitiza valores, verifica permissões, anti-cheat, limites). Se válido, coloca o evento em um `persistence queue` por user_id.
4) Batching: `persistence.lua` agrupa mudanças por user_id e por tipo (userdata, money, inventory) por janelas curtas (ex.: 300–1000ms) e executa uma transação `BEGIN; ... COMMIT;` com prepared statements via `oxmysql`.
5) Confirmação: após COMMIT, server publica resultado ao cliente e atualiza `vRP.user_tables` persistente em memória.

Detalhes técnicos e medidas de segurança:
- Prepared statements: todas as queries usando `vRP.prepare("namespace/query_name", "SQL...")` e `vRP.query`/`vRP.execute`.
- Per-user locks: antes de aplicar um lote de escrita, adquirir lock leve para evitar duas threads gravando o mesmo user simultaneamente.
- Rate-limit client requests: 5–10 requests por segundo por tipo crítico; solicitações excedentes são enfileiradas ou rejeitadas concisamente.
- Input validation: strings sem controle (nicknames, descriptions) passam por sanitização e tamanho máximo.
- Auth token RPC: para ações críticas, gerar token server-side após login e validador em cada chamada sensível.
- Logging e auditoria: gravar operações críticas em um log de auditoria (apenas metadata) e usar webhooks para alertas de exceções.
- DB indices: garantir índices em `vrp_user_ids(identifier)`, `vrp_users(id)`, `vrp_user_data(user_id,dkey)`, e índices compostos onde houver JOINs frequentes.

Mecanismo de compatibilidade com códigos legados:
- `drivers/compatibility.lua` expõe funções `QueryAsync`, `QueryResultAsync` e `QueryScalarAsync` mapeando para `oxmysql` equivalents para evitar quebrar scripts que usam `GHMattiMySQL` ou `mysql-async` exports.
- Deprecar adaptadores: primeiro manter adaptador, depois migrar módulos diretamente para `vRP.prepare` + `vRP.query` com driver `oxmysql`.

Checklist prático de migração (alto nível)
1) Preparar staging: clonar base, restaurar DB de staging, instalar `oxmysql` em Ressourcen.
2) Adicionar `drivers/compatibility.lua` que mapeia as chamadas antigas para `oxmysql`.
3) Atualizar `cfg/base.lua` para `driver = "oxmysql"` (staging primeiro).
4) Testar login, criação de user, gravação/recuperação de userdata, e ações que usam `vrp.prepare`.
5) Migrar adaptadores específicos: converter `vrp_ghmattimysql/init.lua` para chamar `drivers/compatibility` ou remover após mover os módulos.
6) Medir latência de queries e ajustar batching window e tamanho de lotes.
7) Promover para produção apenas após checklist de testes automatizados e manual QA.

Checklist de índices/queries (prioridade):
- Indexar `vrp_user_ids(identifier)` (alta).
- Indexar `vrp_user_data(user_id)` e `vrp_srv_data(dkey)` conforme padrão de consultas.
- Revisar queries que fazem `SELECT *` e substituí-las por colunas específicas.
- Criar índices compostos se queries filtrarem por múltiplas colunas de forma recorrente.

Checklist de testes e rollback:
- Smoke tests: login, logout, spawn, trocar dinheiro, guardar item, recuperar inventário.
- Testes de carga: simular N logins e N operações por segundo (foco em gravações) para ajustar batching.
- Rollback: ter snapshot SQL e script para reverter `cfg/base.lua` e reincluir `GHMattiMySQL` caso grave falha.

Observações finais:
- Mantemos a modularidade do vRP: scripts externos continuam a usar `vRP.*` e `TriggerEvent/TriggerClientEvent` normalmente.
- A diferença está na organização interna (server/ client splits, drivers/compatibility, persistence queue) que melhora segurança e performance mas é transparente para módulos bem escritos.
- Se desejar, prossigo para gerar a `drivers/compatibility.lua` de exemplo e um patch sugerido para `cfg/base.lua` + `vrp_ghmattimysql` adaptador.

