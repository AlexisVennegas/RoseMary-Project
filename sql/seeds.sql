-- =====================================================================
--  RoseMary · Datos de prueba (seeds): categorías y 10 flores
--  Ejecutar DESPUÉS de 01_estructura.sql:
--      source C:/ruta/02_seeds.sql
--  La columna "imagen" guarda la RUTA de la foto (no la foto). Los archivos
--  deben estar en src/main/webapp/img/flores/ con EXACTAMENTE estos nombres.
--  Es seguro volver a ejecutarlo: vacía las flores y las inserta de nuevo.
-- =====================================================================

USE rosemary;

-- 1) Categorías (INSERT IGNORE: si ya existen, no da error ni las duplica)
INSERT IGNORE INTO categoria (nombre, descripcion) VALUES
  ('Rosas',            'La flor más clásica, en distintos colores y significados.'),
  ('Tulipanes',        'Flores de primavera de colores vivos y tallo elegante.'),
  ('Flores de campo',  'Flores frescas y alegres para ramos informales.'),
  ('Follaje',          'Hojas y ramas para completar y dar volumen al ramo.');

-- 2) Flores. Se vacía la tabla para poder repetir el script sin duplicados.
--    (Si ya hay pedidos o carritos que usan flores, este DELETE fallará:
--     en ese caso vuelve a crear la base con 01_estructura.sql.)
DELETE FROM flor;
ALTER TABLE flor AUTO_INCREMENT = 1;

-- id_categoria se busca por el NOMBRE de la categoría para no depender
-- del número de id que haya tocado en cada ordenador.
INSERT INTO flor (nombre, descripcion, precio, stock, imagen, id_categoria) VALUES
                                                                                ('Rosa roja',
                                                                                 'Símbolo clásico del amor y la pasión. Tallo largo y flor de cierre perfecto.',
                                                                                 2.50, 80, 'img/flores/rosas-rojas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Rosas')),

                                                                                ('Rosa rosa',
                                                                                 'Transmite gratitud y admiración. Un regalo suave y delicado.',
                                                                                 2.50, 80, 'img/flores/rosas-rosas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Rosas')),

                                                                                ('Rosa blanca',
                                                                                 'Asociada a la pureza y a los nuevos comienzos. Muy habitual en bodas.',
                                                                                 2.50, 60, 'img/flores/rosas-blancas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Rosas')),

                                                                                ('Tulipán naranja',
                                                                                 'El tulipán es originario de Asia central y se hizo famoso en los Países Bajos.',
                                                                                 1.80, 70, 'img/flores/tulipanes-naranjas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Tulipanes')),

                                                                                ('Tulipán rosa',
                                                                                 'Un tono tierno que simboliza el afecto. Dura más con agua fría.',
                                                                                 1.80, 70, 'img/flores/tulipanes-rosas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Tulipanes')),

                                                                                ('Margarita',
                                                                                 'Lo que parecen pétalos son en realidad flores pequeñas agrupadas en una sola.',
                                                                                 1.20, 100, 'img/flores/margaritas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Flores de campo')),

                                                                                ('Girasol',
                                                                                 'De jóvenes, los girasoles giran siguiendo el movimiento del sol durante el día.',
                                                                                 2.20, 50, 'img/flores/girasoles.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Flores de campo')),

                                                                                ('Gerbera naranja',
                                                                                 'Es originaria de Sudáfrica y pertenece a la misma familia que la margarita.',
                                                                                 2.00, 60, 'img/flores/gerberas-naranjas.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Flores de campo')),

                                                                                ('Lavanda',
                                                                                 'Aroma relajante muy apreciado. Se puede secar y conserva su perfume.',
                                                                                 1.50, 90, 'img/flores/lavanda.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Flores de campo')),

                                                                                ('Eucalipto',
                                                                                 'Hojas plateadas de aroma fresco. Se seca bien y conserva su forma.',
                                                                                 1.00, 100, 'img/flores/eucalipto.webp',
                                                                                 (SELECT id FROM categoria WHERE nombre = 'Follaje'));

-- Comprobación
SELECT id, nombre, precio, stock, imagen FROM flor;