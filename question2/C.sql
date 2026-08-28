--page 9 of 15 results per page as offset = (9-1)*15=120
SELECT f.rfam_id AS family_name, f.rfam_acc AS family_accession, MAX(rf.length) AS max_length
FROM family f
JOIN full_region fr ON f.rfam_acc = fr.rfam_acc
JOIN rfamseq rf ON fr.rfamseq_acc = rf.rfamseq_acc
GROUP BY f.rfam_id, f.rfam_acc
HAVING max_length > 1000000
ORDER BY max_length DESC
LIMIT 15 OFFSET 120;

--OUTPUT
-- snoR100,RF01219,836514780
-- snoR101,RF01155,836514780
-- snoR104,RF01220,836514780
-- snoR11,RF00349,836514780
-- snoR2,RF01292,836514780
-- snoR26,RF01286,836514780
-- snoR64,RF00267,836514780
-- snoR71,RF00097,836514780
-- snoR80,RF01224,836514780
-- snoR83,RF01227,836514780
-- snoR8a,RF01284,836514780
-- snoR99,RF01208,836514780
-- SNORD33,RF00133,836514780
-- snoU49,RF01300,836514780
-- snoU61,RF01170,836514780
