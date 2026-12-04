-- mod-dynamic-scaling: the .temucraft difficulty commands as RBAC permissions 104401-104449. Re-runnable.
-- The player commands (show, set within the server's limits, reset, vote, preview) are linked to the player roles
-- 195 and 1010; reload is admin only (192, 1014). Grant or deny per account with .rbac account grant / deny.
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` BETWEEN 104401 AND 104449;
DELETE FROM `rbac_permissions` WHERE `id` BETWEEN 104401 AND 104449;
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(104401, 'Command: temucraft difficulty'),
(104402, 'Command: temucraft difficulty set'),
(104403, 'Command: temucraft difficulty reset'),
(104404, 'Command: temucraft difficulty vote'),
(104405, 'Command: temucraft difficulty preview'),
(104420, 'Command: temucraft difficulty reload');
-- Tofu: link only to roles that exist in this rbac_permissions table (roles 1010 and 1014 are not on every server, and a missing one fails the foreign key).
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`)
SELECT l.`id`, l.`linkedId` FROM (
    SELECT 195 AS `id`, 104401 AS `linkedId` UNION ALL SELECT 1010, 104401
    UNION ALL SELECT 195, 104402 UNION ALL SELECT 1010, 104402
    UNION ALL SELECT 195, 104403 UNION ALL SELECT 1010, 104403
    UNION ALL SELECT 195, 104404 UNION ALL SELECT 1010, 104404
    UNION ALL SELECT 195, 104405 UNION ALL SELECT 1010, 104405
    UNION ALL SELECT 192, 104420 UNION ALL SELECT 1014, 104420
) AS l
INNER JOIN `rbac_permissions` AS p ON p.`id` = l.`id`;
