INSERT INTO continents (name) VALUES (
        ('Europe'),
        ('Asia'),
        ('Africa')
);

INSERT INTO countries (name, continent_id, population, area) VALUES (
        ('France', 1, 67000000, 551695),
        ('Germany', 1, 83000000, 357022),
        ('Armenia', 1, 2800000, 29743),
        ('Japan', 2, 125000000, 377975),
        ('China', 2, 1400000000, 9596961),
        ('Kenya', 3, 55000000, 580367),
        ('Nigeria', 3, 216000000, 923768)
);


INSERT INTO people (name) VALUES (
        ('Alice'),
        ('Bob'),
        ('Charlie'),
        ('David'),
        ('Alice')
);

INSERT INTO citizenship (person_id, country_id) VALUES (
        (1, 1), (1, 3), (2, 2), (3, 4), (3, 1), (3, 7), (4, 3)
);