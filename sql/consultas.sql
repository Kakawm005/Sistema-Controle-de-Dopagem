USE db_SistemaControleDopagem;

-- Ordens de teste, incluindo as que ainda não têm resultado.
SELECT t.CodOrdTeste AS ordem,
       CONCAT(a.nome, ' ', a.sobrenome) AS atleta,
       e.nome AS esporte,
       l.nome AS laboratorio,
       t.status,
       COALESCE(r.resultado, 'Sem resultado') AS resultado
FROM teste AS t
JOIN atleta AS a ON a.id_atleta = t.id_atleta_fk
JOIN esporte AS e ON e.id_esporte = t.id_esporte_fk
JOIN laboratorio AS l ON l.id_laboratorio = t.id_laboratorio_fk
LEFT JOIN resultado_teste AS r ON r.id_teste_fk = t.id_teste
ORDER BY t.CodOrdTeste, r.id_resultado;

-- Amostras por atleta com tipo, código e equipamento de coleta.
SELECT CONCAT(a.nome, ' ', a.sobrenome) AS atleta,
       am.num_amostra_parcial AS amostra,
       am.cod_amostra_parcial AS codigo,
       ta.nome AS tipo,
       eq.modelo AS equipamento
FROM amostra AS am
JOIN atleta AS a ON a.id_atleta = am.id_atleta_fk
JOIN equipamento AS eq ON eq.id_equipamento = am.id_equipamento_fk
LEFT JOIN tipo_amostra AS ta ON ta.id_amostra_fk = am.id_amostra
ORDER BY a.id_atleta, am.id_amostra, ta.id_tipo_amostra;
