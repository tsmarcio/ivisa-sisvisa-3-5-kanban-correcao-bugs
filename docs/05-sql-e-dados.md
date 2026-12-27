# 05 — SQL e dados

## Como eu usava SQL Server na sustentação

1. **Diagnosticar antes de alterar** — status do requerimento, histórico da licença, datas de concessão/vigência, pagamento/apropriação/baixa, vínculos e duplicidades.
2. **Quantificar o lote** — transformar relato individual em conjunto afetado (ex.: 1.856, 111 e 54 inscrições nos agregados do quadro).
3. **Corrigir com script validado** — inserção de licenças manuais em histórico e em requerimento de autodeclaração, ajuste de status/data/CEP quando autorizado e conferido.
4. **Validar em desenvolvimento** — executar, comparar contagens antes/depois e só então agendar produção.
5. **Relatar para gestão** — queries de relatório de eventos, filtro por data e levantamentos de erros/demandas.

## Tabelas citadas nos cards (nomes apenas)

Os cards citam, entre outras, as tabelas de **histórico de licença** e de **requerimento de autodeclaração** como destino de scripts de inserção de licenças criadas manualmente. Nesta vitrine, nenhum schema, coluna sensível ou script real de produção é publicado.

## Exemplo demonstrativo

O arquivo [../exemplos/consultas-de-diagnostico.sql](../exemplos/consultas-de-diagnostico.sql) mostra, com nomes genéricos, o raciocínio de consultas que eu fazia: identificar pagamento sem baixa, rascunho bloqueando novo requerimento, licença duplicada ativa e divergência de classificação. É material de demonstração, não código de produção.

## Cuidados que eu seguia

- `SELECT` de conferência antes de qualquer `UPDATE/INSERT`.
- Contagem do conjunto afetado registrada no card (agregado, sem expor pessoas).
- Script testado em desenvolvimento e execução em produção agendada/registrada.
- Sem alteração “no escuro” em dado regulado: regra e impacto conferidos com suporte/área.
- Planilha de duplicidade tratada como dado de trabalho interno — nunca como material público.
