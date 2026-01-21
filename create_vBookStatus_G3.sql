

CREATE VIEW vBookStatus AS
SELECT DISTINCT  i.item_id,   i.item_title,  b.author, b.status
FROM Items i JOIN Books b ON i.item_id = b.item_id
WHERE b.status = 'available';


select * from vBookStatus;