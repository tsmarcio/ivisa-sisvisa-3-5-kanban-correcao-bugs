# SISVISA 3.5 no IVISA-Rio — os chamados de manutenção que eu atendia

> Prints do quadro de manutenção do Trello, com os dados sensíveis ocultados. Não tem código de produção nem dado de requerente, servidor ou estabelecimento.

![Cards do Trello de manutenção do SISVISA 3.5: scripts SQL para licenças manuais](imagens/trello-sisvisa-01-sql-e-scripts.jpg)

*Print do quadro de manutenção: scripts para inserir no banco as licenças que tinham sido criadas à mão.*

Eu trabalhava na sustentação do **SISVISA 3.5**, o sistema de licenciamento sanitário do Rio (IVISA-Rio), pela Rio Saúde, de **julho de 2023 a fevereiro de 2025**.

Eu não desenvolvi o sistema inteiro. Meu trabalho era **manter o sistema funcionando em produção**: o suporte abria o chamado, ele virava um card no Trello e eu pegava daí — lia o relato, conferia no banco o que tinha acontecido, corrigia, testava em homologação e só então mandava para produção, sem travar quem precisava da licença.

**Portfólio:** https://tsmarcio.github.io/powerbi-portfolio/ · **LinkedIn:** https://www.linkedin.com/in/m%C3%A1rcio-teles-63191387/

## 🛠️ Ferramentas

SQL Server · Trello (Kanban) · análise de logs e de banco de dados · scripts SQL de diagnóstico e correção · homologação em ambiente de desenvolvimento · abertura e acompanhamento de chamados IPLAN · planilhas de conferência e validação · Power BI / relatórios (apoio à gestão)

## 💻 Linguagens usadas

SQL (T-SQL) · leitura e análise de código de aplicação e de regras de negócio · Markdown (documentação)

## O que eu fazia no dia a dia

- **Investigava incidentes de licenciamento sanitário** vindos do suporte: erro ao outorgar inscrição, licença paga e não liberada, ausência da opção de novo requerimento, erro 500 ao imprimir/validar licença, cancelamento bloqueado e divergências de cadastro.
- **Diagnosticava no banco de dados (SQL Server)** antes de mexer: conferia status do requerimento, histórico da licença, apropriação do pagamento, vínculos entre requerente/outorgado/estabelecimento e registros duplicados ou “lixo” (rascunhos sem protocolo).
- **Localizava causa raiz em lote**, não só caso a caso: por exemplo, erro localizado para o indeferimento automático de **1.856 inscrições municipais**, com query de identificação feita e encaminhamento ao setor responsável.
- **Criava, validava e agendava scripts de correção** — primeiro em desenvolvimento, com conferência do resultado, e só depois execução/agendamento em produção.
- **Apoiava integrações e regras reguladas**: pagamento de DARM, retorno do SICOP, cadastros DIEF/SINAE, Carioca Digital e fluxos de outorga, renovação, REPA e licenciamento com/sem inspeção.
- **Organizava o trabalho em Kanban** (Backlog → Desenvolvimento → Homologação → Fase de Teste → Revisão de código → Concluído), transformando relato de suporte em atividade DEV clara, priorizada e rastreável.
- **Comunicava com suporte, gestão e IPLAN**: traduzia o problema técnico para a área usuária, pedia evidência quando faltava, abria chamado externo quando a correção dependia de outro órgão/sistema e acompanhava até a resposta.
- **Produzia relatórios e indicadores para a gestão**, incluindo páginas/relatórios de eventos com filtro por data e levantamentos de erros e demandas para amostragem.

## Como um chamado andava, do suporte até a produção

![Como um chamado andava no Trello de manutenção do SISVISA 3.5](imagens/fluxo-kanban.svg)

1. **Entender o relato** — separar sintoma (“não consigo outorgar”), contexto (tipo de licença, prazo, pagamento) e impacto para o requerente/fiscal.
2. **Reproduzir e conferir no banco** — status, datas de concessão/vigência, histórico, pagamento apropriado, duplicidades e vínculos. Sem evidência, não há correção.
3. **Classificar a causa** — dado inconsistente, regra de negócio, integração externa, rascunho/duplicidade, classificação de complexidade/risco ou erro de aplicação.
4. **Decidir a menor correção segura** — ajuste pontual, script em lote, correção de query/relatório, orientação ao suporte ou chamado IPLAN.
5. **Validar em desenvolvimento/homologação** — executar, conferir contagens antes/depois e efeito colateral em casos vizinhos.
6. **Agendar/executar em produção com registro** — o que foi feito, em quantos registros (agregado) e o que ficou pendente de outro setor.
7. **Fechar o ciclo com o suporte** — retorno claro: resolvido, aguardando resposta, em monitoramento ou encaminhado.

Detalhes: [Fluxo Kanban](docs/02-fluxo-kanban.md) · [Cases anonimizados](docs/04-cases-anonimizados.md)

## Os prints do quadro

### Como o chamado andava no Trello

![Fluxograma Kanban de sustentação do SISVISA 3.5: Backlog, Desenvolvimento, Homologação, Fase de Teste, Revisão de código e Concluído, com abertura de chamados IPLAN](imagens/fluxo-kanban.svg)

*Cada relato do suporte entrava no Backlog, era diagnosticado e corrigido em Desenvolvimento, validado em Homologação e na Fase de Teste, passava por Revisão de código e só então era Concluído, com retorno ao suporte. Quando a correção dependia de outro órgão ou sistema, abria-se chamado IPLAN sem perder o card de vista.*

### 1. Scripts SQL para licenças manuais

![Cards do Trello: banco de dados e scripts SQL](imagens/trello-sisvisa-01-sql-e-scripts.jpg)

*tratativa de dados para relatório de eventos em SQL Server de produção, scripts de inserção de licenças criadas manualmente nas tabelas de histórico de licença e de requerimento de autodeclaração, validação de licenças manuais e de inscrições duplicadas, verificação dos scripts em desenvolvimento e agendamento da execução em produção.*

### 2. Quando o problema era em lote

![Cards do Trello: diagnósticos registrados](imagens/trello-sisvisa-02-diagnosticos.jpg)

*localização da causa raiz em lote — erro de indeferimento SICOP de 1.856 inscrições com query de identificação, 111 inscrições com apropriação afetada pelo fim de semana de carnaval, 54 boletos pagos e apropriados sem baixa, e verificação no banco de pagamentos não apropriados.*

### 3. Regra de negócio no dia a dia

![Cards do Trello: sustentação e regras de negócio](imagens/trello-sisvisa-03-sustentacao.jpg)

*alteração da numeração POA do registro REPA em produção, investigação de log do sistema, conferência de pagamento de LSAT não liberada para impressão, classificação de complexidade e risco divergente na licença, erro 500 ao imprimir LSAT deferida e fluxo de inspeção/fiscalização que não encaminhava a ordem de serviço para “Consultar OS Concluída”.*

### 4. Relatórios que eu fazia

![Cards do Trello: relatórios e indicadores KPI](imagens/trello-sisvisa-04-relatorios-kpi.jpg)

*criação de páginas de KPI de eventos com filtro por data, organizador, fornecedor e sem LSAT; manipulação de dados e correção das queries do relatório de eventos; relatório com informações do SINAE; levantamento de erros e demandas do SISVISA 3.5 para a Presidência; e relatório SQL para o SisCursos.*

### 5. Organização do trabalho

![Cards do Trello: gestão de demandas e entregas](imagens/trello-sisvisa-05-gestao-de-demandas.jpg)

*criação e manutenção das atividades DEV no Trello a partir dos chamados do suporte, análise e configuração de sistema de tickets, homologação do REPA Automático, verificação de scripts em desenvolvimento, tratativa de dados em produção e abertura de chamados IPLAN.*

## Os problemas que mais apareciam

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

## Números que ficaram registrados no quadro

São os números que estavam escritos nos próprios cards:

- **1.856 inscrições municipais** em erro localizado de indeferimento via SICOP — query feita, erro encontrado e encaminhamento ao setor responsável (30/05/2024).
- **111 inscrições** com valores não apropriados corretamente porque a data de pagamento caiu no fim de semana de carnaval.
- **54 inscrições** com boletos pagos e apropriados corretamente, mas sem a baixa correspondente.
- **REPA Automático** em homologação entre **março e junho**, com alerta explícito para não enviar a produção antes de terminar a homologação.
- Scripts de inserção de licenças manuais nas tabelas de histórico de licença e de requerimento de autodeclaração, com **validação em desenvolvimento e agendamento em produção**.

Contexto e limites desses números: [Métricas e resultados](docs/07-metricas-e-resultados.md)

## O que esse trabalho me deu de experiência

- **Sustentação N2/N3 de sistema crítico em produção** — triagem, priorização por impacto e correção sem parar a operação.
- **SQL Server / T-SQL** — diagnóstico, queries de identificação em lote, scripts de correção validados e relatórios.
- **Análise de incidentes e causa raiz** — do relato do suporte à evidência no banco e à regra de negócio.
- **Regras de negócio reguladas** — licenciamento sanitário, outorga, renovação, vigência, complexidade/risco, REPA.
- **Integrações** — SICOP, DARM, DIEF, SINAE, Carioca Digital e chamados IPLAN.
- **Kanban / Trello** — fluxo visual, etiquetas de prioridade/observação/resolvido e rastreabilidade.
- **Homologação e mudança segura** — desenvolvimento → teste → revisão → produção agendada.
- **Comunicação com suporte, gestão e órgãos externos** — retorno claro, pedido de evidência e acompanhamento.

## Como organizei este material

O quadro original tinha centenas de relatos individuais. Para mostrar o trabalho sem expor ninguém, organizei por **tipo de problema**, não por pessoa ou processo:

- [01 — Contexto e papel](docs/01-contexto-e-papel.md)
- [02 — Fluxo Kanban](docs/02-fluxo-kanban.md)
- [03 — Categorias de bugs](docs/03-categorias-de-bugs.md)
- [04 — Cases anonimizados](docs/04-cases-anonimizados.md)
- [05 — SQL e dados](docs/05-sql-e-dados.md)
- [06 — Integrações e regras de negócio](docs/06-integracoes-e-regras-de-negocio.md)
- [07 — Métricas e resultados](docs/07-metricas-e-resultados.md)
- [Exemplos demonstrativos de consultas de diagnóstico](exemplos/consultas-de-diagnostico.sql)
- [Boas práticas (9 documentos)](docs/boas-praticas/00-README.md)

## Sobre os dados nos prints

Aqui só entram **recortes do quadro com os dados sensíveis ocultados**: sem nome de requerente ou servidor, número de processo, documento, razão social, guia de pagamento ou link interno. Os cases são descritos por padrão de problema e por agregados. As consultas SQL são **demonstrativas e genéricas**, apenas para mostrar o raciocínio de diagnóstico — não são scripts de produção. Quando um card apenas relatava o problema, o texto aqui fala em investigação/diagnóstico, sem afirmar uma resolução que o material não comprova.

## Autor

**Márcio Teles** — Analista de Sistemas Sênior (17+ anos; C#/.NET, dados/BI e infraestrutura), MTS Informática e Consultoria desde 2009.

Portfólio: https://tsmarcio.github.io/powerbi-portfolio/ · LinkedIn: https://www.linkedin.com/in/m%C3%A1rcio-teles-63191387/

*Sem licença definida: material de apresentação profissional; não autoriza uso de código, dados ou material interno de terceiros.*
