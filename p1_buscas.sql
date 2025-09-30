-- consulta que exiba, para cada empresa prestadora de servico, o numero de servicos ja concluidos e o custo total desses servicos
SELECT e.`nomeEmpresa`, COUNT(r.`idServico`)AS numeroServicos
FROM `Empresa` AS e
JOIN `PrestadoraServico` AS eps ON e.`cnpj`=eps.`cnpj`
JOIN `Responsavel_servico_empresa` AS r ON eps.`cnpj` = r.`cnpj`
JOIN `Servico` AS s ON r.idServico = s.idServico
GROUP BY r.`cnpj`;
-- elabore uma consulta SQL que liste, para cada pessoa inscrita em tarefas, o numero de tarefas distintas em que se inscreveu no período dos últimos 12 meses