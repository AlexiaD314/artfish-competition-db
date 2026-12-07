USE artfish_db;

-- View for aggregated poster scores
CREATE OR REPLACE VIEW vw_poster_rankings AS
SELECT 
    p.poster_id,
    p.title AS poster_title,
    p.book_inspired,
    c.category_name,
    pt.full_name AS participant_name,
    s.school_name,
    COUNT(js.score_id) AS evaluations_count,
    ROUND(AVG((js.creativity_score + js.relevance_score + js.technique_score) / 3), 2) AS final_score
FROM posters p
JOIN participants pt ON p.participant_id = pt.participant_id
JOIN schools s ON pt.school_id = s.school_id
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN jury_scores js ON p.poster_id = js.poster_id
WHERE p.status = 'Approved'
GROUP BY p.poster_id, p.title, p.book_inspired, c.category_name, pt.full_name, s.school_name;

-- Stored procedure to submit or update a jury evaluation
DELIMITER //
CREATE PROCEDURE sp_submit_jury_score(
    IN p_poster_id INT,
    IN p_jury_id INT,
    IN p_creativity DECIMAL(4,2),
    IN p_relevance DECIMAL(4,2),
    IN p_technique DECIMAL(4,2),
    IN p_feedback TEXT
)
BEGIN
    INSERT INTO jury_scores (poster_id, jury_id, creativity_score, relevance_score, technique_score, feedback)
    VALUES (p_poster_id, p_jury_id, p_creativity, p_relevance, p_technique, p_feedback)
    ON DUPLICATE KEY UPDATE
        creativity_score = VALUES(creativity_score),
        relevance_score = VALUES(relevance_score),
        technique_score = VALUES(technique_score),
        feedback = VALUES(feedback),
        evaluated_at = CURRENT_TIMESTAMP;
END //
DELIMITER ;

-- Analytical query: Top 3 posters per category with at least 2 evaluations
SELECT *
FROM vw_poster_rankings
WHERE evaluations_count >= 2
ORDER BY category_name ASC, final_score DESC;
