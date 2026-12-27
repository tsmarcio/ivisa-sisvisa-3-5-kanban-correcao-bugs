# IVISA — Vitrine: Kanban SISVISA 3.5 e Correção de Bugs

> **Vitrine pública de apresentação profissional. Não contém código de produção nem dado identificável de requerentes, servidores ou estabelecimentos. As evidências do Trello abaixo são recortes reais do quadro de manutenção, com os identificadores sensíveis ocultados.**

![Capa da vitrine SISVISA 3.5](imagens/capa.svg)

**Sustentação, análise de incidentes e correção de bugs do SISVISA 3.5** — sistema de licenciamento sanitário usado pela Vigilância Sanitária do Rio de Janeiro (IVISA-Rio), no período de **jul/2023 a fev/2025** (Rio Saúde / IVISA-Rio).

Meu papel não foi “desenvolver o sistema inteiro”: foi **manter um sistema regulado, crítico e em produção funcionando** — lendo chamados reais do suporte, investigando a causa no banco de dados e nas regras de negócio, corrigindo dados e fluxos com script validado, apoiando homologação e acompanhando a entrada em produção sem travar quem precisava da licença sanitária.

**Portfólio:** https://tsmarcio.github.io/powerbi-portfolio/ · **LinkedIn:** https://www.linkedin.com/in/m%C3%A1rcio-teles-63191387/

## 🛠️ Ferramentas

SQL Server · Trello (Kanban) · análise de logs e de banco de dados · scripts SQL de diagnóstico e correção · homologação em ambiente de desenvolvimento · abertura e acompanhamento de chamados IPLAN · planilhas de conferência e validação · Power BI / relatórios (apoio à gestão)

## 💻 Linguagens usadas

SQL (T-SQL) · leitura e análise de código de aplicação e de regras de negócio · Markdown (documentação)

## O que eu fazia, em impacto

- **Investigava incidentes de licenciamento sanitário** vindos do suporte: erro ao outorgar inscrição, licença paga e não liberada, ausência da opção de novo requerimento, erro 500 ao imprimir/validar licença, cancelamento bloqueado e divergências de cadastro.
- **Diagnosticava no banco de dados (SQL Server)** antes de mexer: conferia status do requerimento, histórico da licença, apropriação do pagamento, vínculos entre requerente/outorgado/estabelecimento e registros duplicados ou “lixo” (rascunhos sem protocolo).
- **Localizava causa raiz em lote**, não só caso a caso: por exemplo, erro localizado para o indeferimento automático de **1.856 inscrições municipais**, com query de identificação feita e encaminhamento ao setor responsável.
- **Criava, validava e agendava scripts de correção** — primeiro em desenvolvimento, com conferência do resultado, e só depois execução/agendamento em produção.
- **Apoiava integrações e regras reguladas**: pagamento de DARM, retorno do SICOP, cadastros DIEF/SINAE, Carioca Digital e fluxos de outorga, renovação, REPA e licenciamento com/sem inspeção.
- **Organizava o trabalho em Kanban** (Backlog → Desenvolvimento → Homologação → Fase de Teste → Revisão de código → Concluído), transformando relato de suporte em atividade DEV clara, priorizada e rastreável.
- **Comunicava com suporte, gestão e IPLAN**: traduzia o problema técnico para a área usuária, pedia evidência quando faltava, abria chamado externo quando a correção dependia de outro órgão/sistema e acompanhava até a resposta.
- **Produzia relatórios e indicadores para a gestão**, incluindo páginas/relatórios de eventos com filtro por data e levantamentos de erros e demandas para amostragem.

## Como eu lia um card e conduzia até produção

![Fluxo Kanban de sustentação](imagens/fluxo-kanban.svg)

1. **Entender o relato** — separar sintoma (“não consigo outorgar”), contexto (tipo de licença, prazo, pagamento) e impacto para o requerente/fiscal.
2. **Reproduzir e conferir no banco** — status, datas de concessão/vigência, histórico, pagamento apropriado, duplicidades e vínculos. Sem evidência, não há correção.
3. **Classificar a causa** — dado inconsistente, regra de negócio, integração externa, rascunho/duplicidade, classificação de complexidade/risco ou erro de aplicação.
4. **Decidir a menor correção segura** — ajuste pontual, script em lote, correção de query/relatório, orientação ao suporte ou chamado IPLAN.
5. **Validar em desenvolvimento/homologação** — executar, conferir contagens antes/depois e efeito colateral em casos vizinhos.
6. **Agendar/executar em produção com registro** — o que foi feito, em quantos registros (agregado) e o que ficou pendente de outro setor.
7. **Fechar o ciclo com o suporte** — retorno claro: resolvido, aguardando resposta, em monitoramento ou encaminhado.

Detalhes: [Fluxo Kanban](docs/02-fluxo-kanban.md) · [Cases anonimizados](docs/04-cases-anonimizados.md)

## Evidências do Trello — fluxograma e o que era feito no quadro

### Fluxograma do trabalho no Kanban

![Fluxograma Kanban de sustentação do SISVISA 3.5: Backlog, Desenvolvimento, Homologação, Fase de Teste, Revisão de código e Concluído, com abertura de chamados IPLAN](imagens/fluxo-kanban.svg)

*Fluxograma de evidência do método: cada relato do suporte entrava no Backlog, era diagnosticado e corrigido em Desenvolvimento, validado em Homologação e na Fase de Teste, passava por Revisão de código e só então era Concluído, com retorno ao suporte. Quando a correção dependia de outro órgão ou sistema, abria-se chamado IPLAN sem perder o card de vista.*

### 1. Banco de dados e scripts

![Prints reais do Trello SISVISA 3.5 — banco de dados e scripts SQL](imagens/prints-trello-01-sql-e-scripts.jpg)

*O que era feito: tratativa de dados para relatório de eventos em SQL Server de produção, scripts de inserção de licenças criadas manualmente nas tabelas de histórico de licença e de requerimento de autodeclaração, validação de licenças manuais e de inscrições duplicadas, verificação dos scripts em desenvolvimento e agendamento da execução em produção.*

### 2. Diagnósticos registrados

![Prints reais do Trello SISVISA 3.5 — diagnósticos registrados](imagens/prints-trello-02-diagnosticos.jpg)

*O que era feito: localização da causa raiz em lote — erro de indeferimento SICOP de 1.856 inscrições com query de identificação, 111 inscrições com apropriação afetada pelo fim de semana de carnaval, 54 boletos pagos e apropriados sem baixa, e verificação no banco de pagamentos não apropriados.*

### 3. Sustentação e regras de negócio

![Prints reais do Trello SISVISA 3.5 — sustentação e regras de negócio](imagens/prints-trello-03-sustentacao.jpg)

*O que era feito: alteração da numeração POA do registro REPA em produção, investigação de log do sistema, conferência de pagamento de LSAT não liberada para impressão, classificação de complexidade e risco divergente na licença, erro 500 ao imprimir LSAT deferida e fluxo de inspeção/fiscalização que não encaminhava a ordem de serviço para “Consultar OS Concluída”.*

### 4. Relatórios e indicadores

![Prints reais do Trello SISVISA 3.5 — relatórios e indicadores KPI](imagens/prints-trello-04-relatorios-kpi.jpg)

*O que era feito: criação de páginas de KPI de eventos com filtro por data, organizador, fornecedor e sem LSAT; manipulação de dados e correção das queries do relatório de eventos; relatório com informações do SINAE; levantamento de erros e demandas do SISVISA 3.5 para a Presidência; e relatório SQL para o SisCursos.*

### 5. Gestão de demandas e entregas

![Prints reais do Trello SISVISA 3.5 — gestão de demandas e entregas](imagens/prints-trello-05-gestao-de-demandas.jpg)

*O que era feito: criação e manutenção das atividades DEV no Trello a partir dos chamados do suporte, análise e configuração de sistema de tickets, homologação do REPA Automático, verificação de scripts em desenvolvimento, tratativa de dados em produção e abertura de chamados IPLAN.*

## Categorias de bugs que eu tratava

![Categorias de bugs](imagens/categorias-de-bugs.svg)

| Categoria | Exemplo de sintoma (anonimizado) | Tipo de investigação |
|---|---|---|
| Outorga de inscrição | Erro ao tentar outorgar uma ou várias inscrições | Vínculo outorgante/outorgado, vigência, mesma atividade/endereço |
| Pagamento DARM / SICOP | Pagou no vencimento, mas a licença foi indeferida e não liberada | Apropriação, baixa, data de pagamento x expiração do boleto |
| Sem opção de novo requerimento | Botão de novo licenciamento não aparece | Rascunho “lixo”, licença ativa/expirada, requerimento em aberto |
| Erro 500 / impressão / validação | Erro ao imprimir licença deferida ou validar pelo link | Dados da licença, atividades, CEP, pré-condições |
| Cancelamento bloqueado | Não consegue cancelar; retorno de tramitação bloqueada do SICOP | Status no sistema externo e guia de tramitação |
| Complexidade, risco e cálculo | Classificação na licença diferente da regra | Motor de cálculo, maior complexidade/risco, geração do DARM |
| Licenças manuais e duplicidade | Duas licenças ativas conflitando após período de contingência | Histórico manual x sistema, duplicidade de inscrições |
| Produto/documentos | Pré-condição para salvar produto não satisfeita | Cadastro do requerente e documentos do comunicado |
| CEP, endereço e vínculo | CEP errado sem conseguir atualizar; vínculo com outro estabelecimento | DIEF/SINAE/alvará e integridade cadastral |
| REPA | Sem opção de novo REPA; boleto zerado; numeração | Regra do registro, homologação do REPA automático |
| Relatórios e KPI | Relatório de eventos e números para a gestão | Queries, filtro por data, organizador/fornecedor |

Tabela completa: [Categorias de bugs](docs/03-categorias-de-bugs.md)

## Números que aparecem no quadro (agregados verificáveis)

Estes são **agregados registrados nos cards de manutenção**, não métricas inventadas de desempenho pessoal:

- **1.856 inscrições municipais** em erro localizado de indeferimento via SICOP — query feita, erro encontrado e encaminhamento ao setor responsável (30/05/2024).
- **111 inscrições** com valores não apropriados corretamente porque a data de pagamento caiu no fim de semana de carnaval.
- **54 inscrições** com boletos pagos e apropriados corretamente, mas sem a baixa correspondente.
- **REPA Automático** em homologação entre **março e junho**, com alerta explícito para não enviar a produção antes de terminar a homologação.
- Scripts de inserção de licenças manuais nas tabelas de histórico de licença e de requerimento de autodeclaração, com **validação em desenvolvimento e agendamento em produção**.

Contexto e limites desses números: [Métricas e resultados](docs/07-metricas-e-resultados.md)

## Competências que um recrutador procura — e onde elas aparecem aqui

- **Sustentação N2/N3 de sistema crítico em produção** — triagem, priorização por impacto e correção sem parar a operação.
- **SQL Server / T-SQL** — diagnóstico, queries de identificação em lote, scripts de correção validados e relatórios.
- **Análise de incidentes e causa raiz** — do relato do suporte à evidência no banco e à regra de negócio.
- **Regras de negócio reguladas** — licenciamento sanitário, outorga, renovação, vigência, complexidade/risco, REPA.
- **Integrações** — SICOP, DARM, DIEF, SINAE, Carioca Digital e chamados IPLAN.
- **Kanban / Trello** — fluxo visual, etiquetas de prioridade/observação/resolvido e rastreabilidade.
- **Homologação e mudança segura** — desenvolvimento → teste → revisão → produção agendada.
- **Comunicação com suporte, gestão e órgãos externos** — retorno claro, pedido de evidência e acompanhamento.

## Como esta vitrine foi organizada

O material original era um quadro de manutenção com centenas de relatos individuais. Para virar portfólio sem expor ninguém, ele foi reorganizado por **competência e padrão de problema**, não por pessoa ou processo:

- [01 — Contexto e papel](docs/01-contexto-e-papel.md)
- [02 — Fluxo Kanban](docs/02-fluxo-kanban.md)
- [03 — Categorias de bugs](docs/03-categorias-de-bugs.md)
- [04 — Cases anonimizados](docs/04-cases-anonimizados.md)
- [05 — SQL e dados](docs/05-sql-e-dados.md)
- [06 — Integrações e regras de negócio](docs/06-integracoes-e-regras-de-negocio.md)
- [07 — Métricas e resultados](docs/07-metricas-e-resultados.md)
- [Exemplos demonstrativos de consultas de diagnóstico](exemplos/consultas-de-diagnostico.sql)
- [Boas práticas (9 documentos)](docs/boas-praticas/00-README.md)

## Sanitização e LGPD

Esta vitrine publica apenas **recortes tratados do quadro, com os identificadores sensíveis ocultados**, e sem nomes de requerentes ou servidores, números de processo, documentos, razões sociais, guias de pagamento ou links internos. Os cases são descritos por padrão de problema e por agregados. As consultas SQL são **demonstrativas e genéricas**, apenas para mostrar o raciocínio de diagnóstico — não são scripts de produção. Quando um card apenas relatava o problema, o texto aqui fala em investigação/diagnóstico, sem afirmar uma resolução que o material não comprova.

## Autor

**Márcio Teles** — Analista de Sistemas Sênior (17+ anos; C#/.NET, dados/BI e infraestrutura), MTS Informática e Consultoria desde 2009.

Portfólio: https://tsmarcio.github.io/powerbi-portfolio/ · LinkedIn: https://www.linkedin.com/in/m%C3%A1rcio-teles-63191387/

*Sem licença definida: vitrine de apresentação profissional; o conteúdo não autoriza uso de código, dados ou material interno de terceiros.*
