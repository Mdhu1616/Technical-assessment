-- ------------------------------------------------------------
-- 2B. Write an SQL query to determine which type of wheat has the longest DNA sequence.
-- Use the appropriate information from the rfamseq and taxonomy tables.
-- Return the relevant wheat type and its DNA sequence length.
--
-- ------------------------------------------------------------

SELECT
    t.species AS wheat_type,
    rs.length AS dna_sequence_length
FROM rfamseq AS rs
JOIN taxonomy AS t
    ON rs.ncbi_id = t.ncbi_id
WHERE t.species LIKE '%wheat%'
  AND rs.mol_type IN ('DNA', 'genomic DNA')
ORDER BY rs.length DESC
LIMIT 1;