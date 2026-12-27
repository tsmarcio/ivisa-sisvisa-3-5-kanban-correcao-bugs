# 02 — Fluxo Kanban

O quadro de manutenção organizava o trabalho em colunas. Abaixo, o que cada etapa significava na prática — sem reproduzir cards individuais.

![Fluxo Kanban](../imagens/fluxo-kanban.svg)

## Backlog

Entrada e triagem. Aqui também ficavam iniciativas de melhoria, como analisar/configurar um sistema de tickets para integração de usuários com a equipe e criar relatório SQL para outro sistema de cursos. Nem tudo que entra é bug: parte é evolução, parte é pedido de informação.

**Minha leitura:** separar urgência (licença travada, prazo vencendo) de importância estrutural (relatório, automação) e pedir evidência faltante cedo.

## Desenvolvimento

Investigação e correção. É onde o relato vira hipótese testável: conferir status, histórico, pagamento, vínculo e regra; debugar comportamento quando necessário; preparar script ou ajuste.

Exemplos de padrão: erro persistente em comunicado de importação, erro na visualização de arquivos para análise de produtos e necessidade de debugar status válidos para liberação do licenciamento.

## Homologação

Validação com a área/suporte antes de produção. Cards resolvidos aguardando resposta ficavam visíveis aqui — homologar não é formalidade, é confirmar que a correção resolve o caso real sem criar outro.

Também era a etapa de tratar dados para relatório de eventos em banco de produção SQL Server, com muitas interações até fechar a regra.

## Fase de Teste

Teste e cuidado com mudança sensível. O exemplo mais claro é o **REPA Automático**: código em desenvolvimento contendo a homologação, com alerta explícito de **não enviar a produção antes de terminar**, para não disparar o REPA incompleto. Isso é gestão de risco de release na prática.

Nesta etapa também entravam solicitação da gestão por gráfico/planilha de erros e demandas para amostragem e conferências de fiscalização/inspeção.

## Revisão de código

Porta de qualidade antes de produção: revisar alteração, script e impacto. Em sistema regulado, revisão não atrasa — evita correção em lote errada.

## Concluído

Fechamento com registro do que foi conferido/corrigido: duplicidade de pagamento, relatório para área usuária, dados divergentes, numeração de registro, atualização de CEP que gerava erro 500 em casos específicos, guia paga sem liberação para impressão, outorga expirada e agendamento de scripts em produção, entre outros padrões.

“Concluído” também incluía **resolvido em monitoramento** quando o problema persistia por dependência externa ou precisava de observação — honestidade de status, sem fechar no papel.

## Abertura de chamados IPLAN

Coluna própria para dependência externa: abrir chamado, registrar número internamente (não publicado aqui), acompanhar e cobrar retorno, mantendo o suporte informado. Saber escalar bem — com evidência e contexto — é parte da sustentação sênior.

## Etiquetas e sinais do quadro

- **Prioridade alta / problema persistente** — impacto ou reincidência.
- **Observação** — contexto que não pode se perder.
- **Importante** — risco de release ou pedido da gestão.
- **Resolvido / aguardando resposta / monitoramento** — estado real, não otimista.

## Criação e manutenção das atividades DEV

Parte do meu trabalho era transformar chamado do suporte em atividade de desenvolvimento bem escrita no Trello: título pelo padrão do problema, contexto mínimo, evidência e próximo passo. Card mal escrito gera retrabalho; card claro acelera diagnóstico, homologação e retorno.
