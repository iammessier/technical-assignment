SELECT tx.species AS wheat_type, rf.length AS sequence_length
FROM rfamseq rf
JOIN taxonomy tx ON tx.ncbi_id = rf.ncbi_id
WHERE tx.species LIKE 'Triticum%'
ORDER BY rf.length DESC
LIMIT 1;
--OUTPUT
--Triticum durum (durum wheat),836514780
