/* DEL1. Remove person and its personal forums and message (sub)threads
\set personId 8796093023099
 */
-- Forum.ModeratorPersonId has no foreign key (it is nullable), so nothing cascades from Person to Forum.
-- Delete the person's personal forums (Album/Wall, the same convention as the Cypher reference);
-- this cascades to their messages, memberships and tags.
DELETE FROM Forum
WHERE ModeratorPersonId = :personId
  AND (title LIKE 'Album %' OR title LIKE 'Wall %')
;
-- Other forums moderated by the person lose their moderator.
UPDATE Forum
SET ModeratorPersonId = NULL
WHERE ModeratorPersonId = :personId
;
DELETE FROM Person
WHERE id = :personId
;
