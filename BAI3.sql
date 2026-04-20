

CREATE TABLE Drivers (
    id INT PRIMARY KEY,
    status VARCHAR(30),
    trust_score INT,
    distance_km DECIMAL(4,2)
);
INSERT INTO Drivers (id, status, trust_score, distance_km) VALUES
(1, 'BUSY', 85, 1.50),
(2, 'AVAILABLE', 85, 1.50),
(3, 'BUSY', 90, 1.00),
(4, 'AVAILABLE', 70, 1.20),
(5, 'AVAILABLE', 88, 0.90),
(6, 'OFFLINE', 92, 0.70),
(7, 'AVAILABLE', 95, 2.00);



SELECT * FROM Drivers
WHERE 
	status = 'AVAILABLE'
    AND  trust_score >= 80 
ORDER BY 
	 distance_km ASC,
    trust_score DESC;
    