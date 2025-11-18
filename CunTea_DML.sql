delete from Look;
delete from Estilista;
DELETE FROM Utilizador;
DELETE FROM Seguivel;
DELETE FROM Conteudo;
DELETE FROM Marca;
DELETE FROM Modelo;
Delete from Evento;
delete from Colecao;
delete from EstilistaCriaColecao;
delete from Roupa;
delete from Segue;
delete from GostaDe;

INSERT INTO Utilizador VALUES
('sampiu', 'pw1', 'rsampaio@ua.pt'),
('sebas', 'gostoDeScat', 'seba@scat.com'),
('miguel', 'leite', 'açores@gmail.com'),
('david', 'pw4', 'david@example.com');

INSERT INTO Seguivel VALUES
(1),(2),(3),(4),(5), (6), (7),      -- Marcas
(10),(11),(12),(13),(14),(15),(16),(17),(18),(19), -- Modelos
(30),(31),(32),(33),(34),(35); -- Estilistas

INSERT INTO Conteudo VALUES
(1000),(1001),(1002),(1003),(1004),(1005),(1006),(1007),(1008),(1009), -- colecao
(2000),(2001),(2002),(2003),(2004),(2005),(2006),(2007),(2008),(2009), -- look
(2010),(2011),(2012),(2013),(2014),(2015),(2016),(2017),(2018),(2019);

INSERT INTO Marca VALUES
(1, 'Gucci', 'Florence', '1921-01-01'),
(2, 'Prada', 'Milan', '1913-03-01'),
(3, 'Louis Vuitton', 'Paris', '1854-05-10'),
(4, 'Balenciaga', 'Paris', '1919-11-20'),
(5, 'Dior', 'Paris', '1946-12-16'),
(6, 'Hérmes', 'Paris', '1837-12-12'),
(7, 'Victoria Secrets', 'California', '1977-6-12');

INSERT INTO Modelo VALUES
(10, 'Emily Stone', 'Runway', 25, 'USA'),
(11, 'Liu Wen', 'Editorial', 30, 'China'),
(12, 'Mateo Silva', 'Runway', 22, 'Brazil'),
(13, 'Aisha Khan', 'Editorial', 27, 'Pakistan'),
(14, 'Sofia Marin', 'Runway', 24, 'Spain'),
(15, 'Noah Feld', 'Commercial', 28, 'Germany'),
(16, 'Chloe Dubois', 'Runway', 23, 'France'),
(17, 'Rafael Costa', 'Runway', 29, 'Portugal'),
(18, 'Hana Suzuki', 'Editorial', 26, 'Japan'),
(19, 'Jade Walker', 'Commercial', 31, 'UK'),
(20, 'Alex Consani', 'Runway', 22, 'USA'),
(21, 'Anok Yai', 'Runway', 27, 'Egypt'),
(22, 'Naomi Campbell', 'Runway', 55, 'UK'),
(23, 'Kate Moss', 51, 'UK'),
(24, 'Linda Evangelista', ),
(25, 'Violet Chachki', ),
(26, 'Tyra Banks', 


INSERT INTO Estilista VALUES
(30, 'Marco Bianchi', 1),
(31, 'Elena Rossi', 2),
(32, 'Thomas Legrand', 3),
(33, 'Sara Kim', 4),
(34, 'Lucas Pereira', 5),
(35, 'Nina Horowitz', NULL); -- freelancer

INSERT INTO Evento VALUES
(1, 1, 2024, 'Fall', 'Milan', 'Gucci Fall Show'),
(2, 1, 2025, 'Spring', 'Paris', 'Gucci Spring Show'),
(3, 2, 2024, 'Winter', 'Milan', 'Prada Winter Collection'),
(4, 3, 2024, 'Fall', 'Paris', 'LV Fall Runway'),
(5, 4, 2024, 'Summer', 'New York', 'Balenciaga Summer Event'),
(6, 5, 2023, 'Winter', 'Paris', 'Dior Winter Gala'),
(7, 3, 2025, 'Summer', 'London', 'LV Summer Show'),
(8, 5, 2024, 'Fall', 'Rome', 'Dior Fall Couture');

INSERT INTO Colecao VALUES
(1000, 'Golden Mirage', 1, 1),
(1001, 'Urban Silk', 1, 1),
(1002, 'Crystal Bloom', 2, 1),
(1003, 'Polar Night', 3, 2),
(1004, 'Voyage Lumière', 4, 3),
(1005, 'NeoTech', 5, 4),
(1006, 'Midnight Frost', 6, 5),
(1007, 'Couture Essence', 8, 5),
(1008, 'Solar Edge', 7, 3),
(1009, 'Eternity Line', 7, 3);

INSERT INTO EstilistaCriaColecao VALUES
(30,1000),(30,1001),(30,1002),
(31,1003),
(32,1004),(32,1008),(32,1009),
(33,1005),
(34,1006),(34,1007),
(35,1008); -- freelancer contributes

INSERT INTO Look VALUES
(2000,1000,'Gold trimmed gown',10),
(2001,1000,'Velvet black suit',12),
(2002,1001,'Urban street set',14),
(2003,1001,'Silk layered dress',16),
(2004,1002,'Crystal embroidered jacket',18),
(2005,1003,'Winter arctic coat',11),
(2006,1003,'Black knit set',19),
(2007,1004,'High couture blazer',17),
(2008,1004,'Luxury leather ensemble',13),
(2009,1005,'Techwear matte black',10),
(2010,1005,'Cyber reflective jacket',16),
(2011,1006,'Blue frost gown',14),
(2012,1006,'Silver winter suit',12),
(2013,1007,'Classic white dress',18),
(2014,1007,'Diamond embroidered coat',11),
(2015,1008,'Summer breeze dress',19),
(2016,1008,'Silk tropical wrap',17),
(2017,1009,'Royal deep-blue gown',15),
(2018,1009,'Parisian haute suit',13);

INSERT INTO Roupa VALUES
(1,2000,1000,'Gold','Gown Top'),
(2,2000,1000,'Cream','Gown Skirt'),
(3,2001,1000,'Black','Suit Jacket'),
(4,2001,1000,'Black','Suit Trousers'),
(5,2002,1001,'Gray','Street Hoodie'),
(6,2002,1001,'Black','Cargo Pants'),
(7,2003,1001,'Red','Silk Dress Top'),
(8,2003,1001,'Red','Silk Skirt'),
(9,2004,1002,'White','Crystal Jacket'),
(10,2004,1002,'Silver','Embroidered Sleeves'),
(11,2005,1003,'Blue','Arctic Coat'),
(12,2005,1003,'White','Thermal Pants'),
(13,2006,1003,'Black','Knit Sweater'),
(14,2006,1003,'Gray','Wool Pants'),
(15,2007,1004,'Navy','Couture Blazer'),
(16,2007,1004,'Black','Tailored Pants'),
(17,2008,1004,'Brown','Leather Jacket'),
(18,2008,1004,'Black','Leather Boots'),
(19,2009,1005,'Black','Tech Jacket'),
(20,2009,1005,'Gray','Tech Pants'),
(21,2010,1005,'Silver','Reflective Jacket'),
(22,2010,1005,'Black','Slim Pants'),
(23,2011,1006,'Blue','Frost Gown Top'),
(24,2011,1006,'Blue','Frost Gown Skirt'),
(25,2012,1006,'Silver','Winter Coat'),
(26,2012,1006,'Gray','Winter Pants'),
(27,2013,1007,'White','Dress Top'),
(28,2013,1007,'White','Dress Skirt'),
(29,2014,1007,'Gray','Coat Body'),
(30,2014,1007,'Black','Coat Sleeves'),
(31,2015,1008,'Yellow','Breeze Dress'),
(32,2015,1008,'Beige','Sandals'),
(33,2016,1008,'Green','Tropical Wrap'),
(34,2016,1008,'Brown','Wrap Belt'),
(35,2017,1009,'Blue','Royal Gown'),
(36,2017,1009,'Gold','Royal Accessories'),
(37,2018,1009,'Black','Haute Suit Jacket'),
(38,2018,1009,'White','Haute Suit Shirt'),
(39,2018,1009,'Black','Haute Suit Pants'),
(40,2018,1009,'Burgundy','Pocket Square');

INSERT INTO Segue VALUES
('sampiu',1),('sampiu',2),('sampiu',3),
('sebas',3),('sebas',4),
('miguel',5),('miguel',1),
('david',2),('david',4),('david',5);

INSERT INTO GostaDe VALUES
('sampiu',1000),('sampiu',2000),('sampiu',2007),
('sebas',1003),('sebas',2009),('sebas',2014),
('miguel',1004),('miguel',2012),('miguel',2018),
('david',1005),('david',2010),('david',2017);

