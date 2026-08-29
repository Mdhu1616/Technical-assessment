-- ------------------------------------------------------------
-- 2C. Write an SQL query to generate a list containing:
--     Family name
--     Family accession
--     Maximum DNA sequence length
--
--     Only include families where the DNA sequence length is
--     greater than 1,000,000.
--
--     The results must:
--     - Be sorted by DNA sequence length in descending order.
--     - Contain 15 results per page.
--     - Return the 9th page of results.
--
--     Page 1 -> results 1-15
--     Page 2 -> results 16-30
--     ...
--     Page 9 -> results 121-135
--
--     The query should return the family accession,
--     family name, and maximum sequence length for the
--     required page.
-- ------------------------------------------------------------

SELECT
    f.rfam_acc AS family_accession,
    f.rfam_id AS family_name,
    MAX(rs.length) AS max_dna_sequence_length
FROM family AS f
JOIN full_region AS fr
    ON f.rfam_acc = fr.rfam_acc
JOIN rfamseq AS rs
    ON fr.rfamseq_acc = rs.rfamseq_acc
WHERE rs.mol_type IN ('DNA', 'genomic DNA')
GROUP BY
    f.rfam_acc,
    f.rfam_id
HAVING MAX(rs.length) > 1000000
ORDER BY max_dna_sequence_length DESC
LIMIT 15 OFFSET 120;