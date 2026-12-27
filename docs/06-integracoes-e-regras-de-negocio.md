# 06 — Integrações e regras de negócio

## Mapa de integrações (visão de sustentação)

| Sistema/ator | Papel no fluxo | O que eu conferia quando falhava |
|---|---|---|
| **SICOP** | Tramitação e retorno de deferimento/indeferimento/cancelamento | Justificativa retornada, guia de tramitação bloqueada, indeferimento após pagamento |
| **DARM** | Guia/taxa de licenciamento | Vencimento, data de pagamento, apropriação, baixa e expiração do boleto |
| **DIEF** | Cadastro fiscal/estabelecimento | Última alteração, CEP/endereço e divergência com a licença |
| **SINAE** | Cadastro/atividades do estabelecimento | Atividades, endereço e relatório por estabelecimento |
| **Carioca Digital** | Identidade/representação do requerente | Se o requerente é o representante da empresa e consegue solicitar |
| **IPLAN** | Chamado externo de infraestrutura/sistema | Abertura com evidência, acompanhamento e retorno ao suporte |
| **Suporte SISVISA** | Porta de entrada do relato | Evidência, contexto, prioridade e comunicação do status |

## Regras que mais geravam incidente

- **Outorga:** quem pode outorgar para quem, vigência da licença do outorgante, mesma atividade/endereço e diferença entre licença inicial e renovação (inclusive data a partir da qual a renovação é permitida).
- **Renovação e vigência:** data de concessão da renovação deve ser o início da vigência renovada — não a data de solicitação do processo. Data errada aqui contamina prazo, fiscalização e nova solicitação.
- **Pagamento:** pagar, apropriar, dar baixa e liberar são etapas distintas; feriado/fim de semana e expiração de boleto mudam o resultado.
- **Novo requerimento:** rascunho sem protocolo, requerimento em aberto ou licença ainda ativa podem esconder a opção de nova solicitação.
- **Complexidade e risco:** vale a maior complexidade/maior risco entre as atividades; divergência afeta DARM e exigência.
- **Licença manual x sistema:** contingência manual precisa ser reconciliada no histórico para não duplicar licença ativa.
- **REPA:** registro com regra própria de renovação/numeração; automação só vai a produção após homologação completa.
- **Alteração de alvará/atividade:** incluir atividade deveria cancelar/afetar a licença atual conforme a regra; quando não cancelava, fiscalização e pesquisa ficavam sem saber se havia licença ativa.

## Por que isso importa para recrutador

Sustentar sistema regulado exige ler regra, dado e integração ao mesmo tempo. O bug raramente está “na tela”: está no encontro entre prazo, status, cadastro externo e histórico.
