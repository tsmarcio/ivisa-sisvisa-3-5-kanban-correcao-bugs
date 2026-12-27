# 04 — Cases anonimizados

Cada case segue **problema → investigação → ação → aprendizado/resultado comprovado**. Quando o material só comprova diagnóstico/encaminhamento, é isso que está escrito — sem inventar fechamento.

## Case 1 — Indeferimento em lote localizado por query (1.856 inscrições)

- **Problema:** padrão de indeferimento via SICOP atingindo muitas inscrições municipais.
- **Investigação:** construção de query para identificar o conjunto afetado e localizar o erro, em vez de tratar reclamação por reclamação.
- **Ação:** erro encontrado, conjunto quantificado (**1.856 inscrições**) e encaminhamento ao setor responsável em **30/05/2024**.
- **Aprendizado:** em sustentação, quantificar o lote muda a conversa: sai do “caso isolado” para decisão de correção estrutural.

## Case 2 — Pagamento no fim de semana de carnaval (111 inscrições)

- **Problema:** valores não apropriados corretamente em **111 inscrições**.
- **Investigação:** cruzamento de data de pagamento com apropriação; a data gerada caiu no fim de semana de carnaval.
- **Ação:** identificação do conjunto afetado para tratamento da apropriação.
- **Aprendizado:** calendário (feriado/fim de semana) é regra de negócio em sistema de pagamento — precisa entrar em teste e em query de conferência.

## Case 3 — Boleto pago e apropriado, sem baixa (54 inscrições)

- **Problema:** **54 inscrições** com boletos pagos e apropriados corretamente pelo sistema, mas sem a baixa correspondente.
- **Investigação:** separar três estados que costumam ser confundidos: pagou, apropriou, deu baixa/liberou.
- **Ação:** identificação do conjunto para regularização da baixa.
- **Aprendizado:** status financeiro parcial é o pior para o usuário — ele pagou e continua travado. Diagnóstico precisa nomear em qual etapa parou.

## Case 4 — Pagou no vencimento e a licença não liberou (padrão recorrente)

- **Problema:** vários relatos do mesmo padrão: DARM pago na data de vencimento (ou um dia antes) e, ainda assim, indeferimento pelo SICOP sem liberação da licença. Também houve padrão de pagamento em prazo em agosto/2023 sem liberação, sem alteração de alvará e com DARM correto.
- **Investigação:** conferir data de pagamento, vencimento, expiração do boleto, apropriação e retorno externo — caso a caso e procurando o padrão comum.
- **Ação:** diagnóstico por evidência e encaminhamento conforme a etapa em que o fluxo parou.
- **Aprendizado:** “pagou” não é um fato único; é uma cadeia (guia → pagamento → apropriação → baixa → deferimento → licença). A correção mora no elo certo.

## Case 5 — Sem opção de novo requerimento por rascunho “lixo”

- **Problema:** requerente não via a opção de novo licenciamento/autodeclaração, mesmo precisando solicitar.
- **Investigação:** existência de rascunhos/requerimentos em aberto sem protocolo, licença anterior ainda ativa ou cancelamento que não liberou nova solicitação.
- **Ação:** identificação do bloqueio e tratamento do rascunho/status conforme a regra, com retorno ao suporte.
- **Aprendizado:** rascunho abandonado é dado operacional, não lixo inofensivo: ele bloqueia fluxo real e precisa de regra de expiração/limpeza.

## Case 6 — Licenças manuais e duplicidade após contingência

- **Problema:** licenças concedidas manualmente em período de contingência passaram a conflitar com licenças do sistema (duas ativas), bloqueando novo requerimento; também havia inscrições duplicadas em planilhas de distribuição.
- **Investigação:** validação de licenças manuais, pesquisa de duplicadas em planilhas disponibilizadas pelo setor responsável e organização da planilha de duplicidade.
- **Ação:** criação de scripts para inserir dados de licenças manuais nas tabelas de histórico de licença e de requerimento de autodeclaração; validação/execução em desenvolvimento e agendamento em produção.
- **Aprendizado:** contingência manual salva a operação no dia, mas cobra reconciliação depois — histórico completo é o que permite o sistema voltar a decidir sozinho.

## Case 7 — REPA Automático: segurar o release também é entregar

- **Problema:** o código em desenvolvimento já continha a homologação do REPA Automático (março a junho); enviar a produção antes da hora dispararia o REPA sem terminar a homologação.
- **Investigação/ação:** alerta explícito no quadro para **não comitar/enviar** até concluir a homologação, mantendo a funcionalidade em teste.
- **Aprendizado:** sustentação sênior inclui dizer “ainda não” com motivo técnico claro — especialmente em automação que gera efeito para terceiros.

## Case 8 — Relatório/KPI de eventos para a gestão

- **Problema:** gestão precisava enxergar eventos e números de erros/demandas para amostragem e decisão.
- **Investigação:** tratativa de dados para relatório de eventos em SQL Server de produção, correção de queries do relatório e criação de páginas de eventos com filtro por data (organizador, fornecedor e sem licença do tipo correspondente).
- **Ação:** relatório/páginas entregues para uso da gestão, com regra conferida em homologação.
- **Aprendizado:** relatório bom não é só query que roda; é definição combinada (o que conta, qual data vale, quem entra no filtro).

## Case 9 — Erro 500 ao atualizar CEP em casos específicos

- **Problema:** atualização de CEP, normalmente rotineira, retornava erro 500 para alguns requerentes específicos; também houve CEP errado sem opção de novo requerimento.
- **Investigação:** comparar caso que funciona x caso que falha, conferir cadastro nas bases relacionadas e necessidade de alteração via banco.
- **Ação:** diagnóstico e correção cadastral validada nos casos tratados, com registro para o suporte.
- **Aprendizado:** “funciona para quase todos” é pista, não consolo: o diferencial do caso que falha costuma ser a causa.

## Case 10 — Complexidade/risco diferente na licença

- **Problema:** classificação de complexidade e risco correta no parâmetro, mas errada na licença/DARM; em outro padrão, o motor de cálculo classificou abaixo do devido.
- **Investigação:** confrontar parâmetro de atividade, regra de maior complexidade/maior risco e resultado gravado.
- **Ação:** localização da divergência para correção de regra/dado e conferência de casos semelhantes.
- **Aprendizado:** em sistema regulado, classificação errada não é detalhe visual — muda taxa, exigência e fiscalização.
