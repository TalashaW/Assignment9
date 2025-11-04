-- Delete a calculation
DELETE FROM calculations
WHERE id = 2;

-- Verify the deletion
SELECT * FROM calculations;
