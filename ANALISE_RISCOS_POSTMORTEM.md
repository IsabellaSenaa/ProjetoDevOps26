
# Análise de Riscos e Post-Mortem — TaskFlow

## 1. Análise de riscos

| Risco | Impacto | Medida preventiva |
|---|---|---|
| Vulnerabilidades nas dependências | Alto | Utilizar pip-audit |
| Vulnerabilidades na imagem Docker | Alto | Utilizar Trivy |
| Falha na aplicação | Alto | Testes automatizados |
| Perda de dados | Alto | Volume persistente |
| Indisponibilidade do monitoramento | Médio | Verificar Prometheus e Grafana |

## 2. Post-mortem

### Cenário analisado

Simulação de uma falha após a atualização
da aplicação TaskFlow.

### Problema identificado

Uma nova versão da aplicação apresenta
erro durante sua execução.

### Impacto

Indisponibilidade temporária da aplicação
para os usuários.

### Identificação

A falha pode ser identificada por meio
dos logs e das métricas de monitoramento.

### Ação corretiva

1. Identificar a versão com falha.
2. Interromper a utilização da versão problemática.
3. Realizar rollback para a versão anterior.
4. Verificar o funcionamento da aplicação.

### Prevenção

- Manter testes automatizados.
- Executar análises de segurança.
- Monitorar logs e métricas.
- Manter versões anteriores disponíveis.

## 3. Resultado esperado

A utilização das práticas DevOps permite
identificar falhas, reduzir riscos e facilitar
a recuperação da aplicação.
