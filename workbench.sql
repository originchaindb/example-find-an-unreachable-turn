-- Find an unreachable turn
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.tiles (id TEXT PRIMARY KEY, leads_to TEXT);

INSERT INTO unishop.tiles VALUES ('Start', 'Bridge'), ('Bridge', 'End'), ('End', NULL), ('Bonus', NULL);

SELECT id, leads_to
FROM unishop.tiles
ORDER BY id;

SELECT a.id
FROM unishop.tiles a LEFT
JOIN unishop.tiles b ON a.id = b.leads_to
WHERE b.id IS NULL
AND a.id <> 'Start';
