Auditoria de Desempenho e Rentabilidade Comercial

# 1. Visão geral
   
Projeto de análise de dados desenvolvido com PostgreSQL, SQL e Power BI, com o objetivo de avaliar o desempenho comercial, identificar gargalos no processo de conversão e encontrar oportunidades de melhoria nas operações de venda.
A análise foi estruturada a partir de cinco dimensões: eficiência comercial, desempenho financeiro, desempenho dos produtos, desempenho das lojas e perfil financeiro dos clientes.

# 2. Tecnologias utilizadas
   
PostgreSQL - armazenamento e consulta dos dados.
SQL - extração, transformação e análise dos dados.
Power BI - modelagem, indicadores e visualização dos resultados.

# 3. Indicadores analisados
   
Visitas à plataforma.
Compras realizadas.
Taxa de conversão.
Visitas sem compra.
Faturamento realizado.
Ticket médio.
Desempenho por produto e loja.
Desempenho por faixa de renda.

# 4. Estrutura do dashboard
   
Página 01 - Visão Executiva

Visão consolidada dos indicadores comerciais e financeiros, com comparações entre produtos, lojas e faixas de renda.
![Visão Executiva](imagens/01-visao-executiva.jpg)

Página 02 - Diagnóstico Executivo

Análise do funil comercial, identificação de pontos de abandono e comparação do desempenho entre produtos e lojas.
![Diagnóstico Executivo](imagens/02-diagnostico-executivo.jpg)

Página 03 - Plano de Ação

Apresentação das oportunidades identificadas e das ações recomendadas para melhorar a eficiência comercial.
![Plano de Ação](imagens/03-plano-de-acao.jpg)

# 5. Principais resultados
    
30.580 visitas à plataforma.
3.788 compras realizadas.
Taxa de conversão geral de 12,39%.
26.792 visitas sem compra.
Faturamento realizado de R$ 210.083.691,23.
Ticket médio de R$ 55.460,32.

# 6. Principais descobertas
   
Desempenho dos produtos: o modelo PALIO apresentou o maior faturamento entre os produtos analisados. O modelo UNO apresentou conversão de 8,88%, indicando a necessidade de investigar possíveis gargalos comerciais.
Desempenho das lojas: a loja ADRIAO apresentou taxa de conversão de 6,44%, abaixo do resultado geral, sendo um ponto prioritário para investigação.
Perfil financeiro: a faixa de baixa renda concentrou a maior parcela do faturamento. A faixa de média renda apresentou ticket médio de R$ 99.654,27, indicando uma oportunidade para investigar o comportamento de compra desse grupo.

# 7. Recomendações estratégicas
    
Investigar os fatores associados à baixa conversão de determinados produtos.
Avaliar diferenças de atendimento e condições comerciais entre lojas.
Identificar os principais motivos de abandono do processo de compra.
Investigar oportunidades comerciais por faixa de renda.
Acompanhar continuamente os indicadores para avaliar os resultados das ações.

# 8. Limitações da análise
    
A base utilizada não disponibiliza dados de custos, margens ou despesas operacionais. Portanto, o faturamento foi utilizado como indicador de desempenho financeiro, sem representar lucro ou rentabilidade líquida.
O potencial não convertido representa uma estimativa baseada nos preços de tabela dos produtos associados a visitas sem compra, não sendo considerado receita efetivamente perdida.

# 9. Arquivo do projeto
    
O arquivo `.pbix` disponibiliza o dashboard desenvolvido no Power BI para exploração das análises e dos indicadores apresentados.
