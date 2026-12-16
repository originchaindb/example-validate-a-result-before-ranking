-- Validate a result before ranking
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.robots (id TEXT PRIMARY KEY, points BIGINT, valid BIGINT, seconds BIGINT);

INSERT INTO unishop.robots VALUES ('A', 90, 0, 12), ('B', 80, 1, 19), ('C', 80, 1, 16);

SELECT id, points, valid
FROM unishop.robots
ORDER BY points DESC, id;

SELECT id, points, seconds
FROM unishop.robots
WHERE valid = 1
ORDER BY points DESC, seconds LIMIT 1;
