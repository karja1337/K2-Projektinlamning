USE EventFlowDB;
GO

-- Verksamhetsfråga: 
    -- Procedur som visar alla planerade evenemang och dess detaljer som hör till ett visst kategori.
-- En resultatrad representerar: 
    -- Ett evenemang med det angivna kategori-id:t.
-- Förväntat resultat: 
    -- Evenemangen och alla dess detaljer inom ett kategori.
-- Så verifierades resultatet:
    -- Testas med @CategoryId = 3.
CREATE PROCEDURE usp_GetScheduledEventByCategory
	@CategoryId INT
AS
BEGIN
	SELECT
		StartDate,
		StartTime,
		OrganizerName,
		Venue,
		Adress,
		Title,
		Description,
		Category
	FROM vw_AllScheduledEventDetails
	WHERE CategoryId = @CategoryId
	ORDER BY StartDate
END;

-- TESTAR Procedur.
EXEC usp_GetScheduledEventByCategory @CategoryId = 3;