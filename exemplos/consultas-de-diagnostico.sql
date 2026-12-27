-- =====================================================================
-- EXEMPLO DEMONSTRATIVO E GENÉRICO — NÃO É SCRIPT DE PRODUÇÃO
-- Vitrine IVISA / SISVISA 3.5 (sustentação e correção de bugs)
--
-- Objetivo: mostrar o raciocínio de diagnóstico em SQL Server que eu
-- usava na sustentação. Tabelas e colunas abaixo são nomes genéricos
-- de demonstração. Nenhum dado real, identificador ou schema sensível
-- está neste arquivo. Em produção, toda correção era precedida de
-- SELECT de conferência, contagem do lote e validação em
-- desenvolvimento antes do agendamento em produção.
-- =====================================================================

-- 1) Pagamento apropriado, mas sem baixa (padrão: pagou e não liberou)
--    Ideia: separar "pagou", "apropriou", "deu baixa" e "liberou".
SELECT
    COUNT(*) AS total_sem_baixa
FROM dbo.PagamentoGuia AS p
INNER JOIN dbo.Requerimento AS r
    ON r.Id = p.RequerimentoId
WHERE p.DataPagamento IS NOT NULL
  AND p.DataApropriacao IS NOT NULL
  AND p.DataBaixa IS NULL
  AND r.Status NOT IN ('DEFERIDO', 'CANCELADO');

-- 2) Indeferimento após pagamento dentro do vencimento (padrão SICOP)
--    Ideia: localizar o lote, não só o caso reclamado.
SELECT
    COUNT(*) AS total_indeferido_apos_pagamento
FROM dbo.Requerimento AS r
INNER JOIN dbo.PagamentoGuia AS p
    ON p.RequerimentoId = r.Id
WHERE r.Status = 'INDEFERIDO'
  AND p.DataPagamento IS NOT NULL
  AND p.DataPagamento <= p.DataVencimento;

-- 3) Rascunho "lixo" bloqueando novo requerimento
--    Ideia: requerimento sem protocolo e antigo pode esconder a opção
--    de nova solicitação para o estabelecimento.
SELECT
    r.EstabelecimentoId,
    COUNT(*) AS rascunhos_sem_protocolo
FROM dbo.Requerimento AS r
WHERE r.Status = 'NOVO'
  AND r.NumeroProtocolo IS NULL
  AND r.DataCriacao < DATEADD(DAY, -30, GETDATE())
GROUP BY r.EstabelecimentoId
HAVING COUNT(*) > 0;

-- 4) Duas licenças ativas para o mesmo estabelecimento (duplicidade)
--    Ideia: licença manual de contingência + licença do sistema.
SELECT
    l.EstabelecimentoId,
    COUNT(*) AS licencas_ativas
FROM dbo.Licenca AS l
WHERE l.Status = 'ATIVA'
  AND l.DataInicioVigencia <= GETDATE()
  AND l.DataFimVigencia >= GETDATE()
GROUP BY l.EstabelecimentoId
HAVING COUNT(*) > 1;

-- 5) Data de concessão de renovação divergente do início da vigência
--    Ideia: renovação deve conceder a partir do início da vigência
--    renovada, não da data de solicitação.
SELECT
    COUNT(*) AS total_data_concessao_divergente
FROM dbo.Licenca AS l
WHERE l.Tipo = 'RENOVACAO'
  AND l.DataConcessao <> l.DataInicioVigencia;

-- 6) Classificação de complexidade/risco divergente do parâmetro
--    Ideia: comparar o resultado gravado com a regra de maior
--    complexidade/maior risco entre as atividades.
SELECT
    COUNT(*) AS total_classificacao_divergente
FROM dbo.Licenca AS l
INNER JOIN dbo.ParametroAtividade AS pa
    ON pa.AtividadeId = l.AtividadePrincipalId
WHERE l.Complexidade <> pa.ComplexidadeEsperada
   OR l.Risco <> pa.RiscoEsperado;

-- 7) Relatório de eventos com filtro por data (visão da gestão)
--    Ideia: definição combinada de período e tipo antes da query.
SELECT
    e.TipoEvento,
    COUNT(*) AS total_eventos
FROM dbo.Evento AS e
WHERE e.DataEvento >= @DataInicio
  AND e.DataEvento < DATEADD(DAY, 1, @DataFim)
GROUP BY e.TipoEvento
ORDER BY total_eventos DESC;

-- =====================================================================
-- Correção (modelo de processo, sem comando real):
-- 1. Rodar o SELECT e registrar a contagem do lote no card.
-- 2. Escrever o script de correção com WHERE restrito ao lote conferido.
-- 3. Executar em desenvolvimento e comparar contagens antes/depois.
-- 4. Homologar com suporte/área e agendar produção com registro.
-- =====================================================================
