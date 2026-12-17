USE roseMary;

CREATE TABLE evento (
                        id BIGINT AUTO_INCREMENT PRIMARY KEY,
                        nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE flor_evento (
                             id_flor BIGINT NOT NULL,
                             id_evento BIGINT NOT NULL,

                             PRIMARY KEY (id_flor, id_evento),

                             FOREIGN KEY (id_flor) REFERENCES flor(id),
                             FOREIGN KEY (id_evento) REFERENCES evento(id)
);

INSERT INTO evento (nombre) VALUES
                                ('Cumpleaños'),
                                ('Bodas'),
                                ('Aniversarios'),
                                ('Luto'),
                                ('Nacimientos');

SELECT * FROM evento;

INSERT INTO flor_evento (id_flor, id_evento) VALUES
                                                 (1, 3),
                                                 (2, 1),
                                                 (2, 5),
                                                 (3, 2),
                                                 (3, 4),
                                                 (4, 1),
                                                 (5, 1),
                                                 (5, 5),
                                                 (6, 1),
                                                 (6, 5),
                                                 (7, 1),
                                                 (8, 1),
                                                 (9, 2),
                                                 (9, 4),
                                                 (10, 2),
                                                 (10, 4);

SELECT f.nombre AS flor, e.nombre AS evento
FROM flor_evento fe
         JOIN flor f ON fe.id_flor = f.id
         JOIN evento e ON fe.id_evento = e.id
ORDER BY f.id, e.id;

UPDATE flor
SET imagen = 'img/flores/rosa-blancas.webp'
WHERE nombre = 'Rosa blanca';

SELECT nombre, imagen
FROM flor
WHERE nombre = 'Rosa blanca';