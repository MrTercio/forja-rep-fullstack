-- Forja Rep | Catálogo inicial de ejercicios
-- Se conservan las filas existentes. Las imágenes quedan pendientes.
-- PostgreSQL asigna el identificador y las fechas de cada alta.
WITH catalogo (name, muscle_group, equipment, instructions) AS (
    VALUES

        -- Pecho
        ('Press de banca', 'Pecho', 'Barra y banco plano', 'Con los pies apoyados, baja la barra hacia el pecho y empuja hacia arriba sin rebotar.'),
        ('Press inclinado con barra', 'Pecho', 'Barra y banco inclinado', 'Apoya la espalda en el banco inclinado, baja la barra hacia la parte alta del pecho y vuelve a subirla.'),
        ('Press declinado', 'Pecho', 'Barra y banco declinado', 'Con las piernas sujetas al banco, baja la barra hacia la parte inferior del pecho y empuja hacia arriba.'),
        ('Aperturas con mancuernas', 'Pecho', 'Mancuernas y banco plano', 'Abre los brazos en arco con los codos ligeramente flexionados y vuelve a juntar las manos sobre el pecho.'),
        ('Fondos en paralelas', 'Pecho', 'Barras paralelas', 'Inclina ligeramente el torso, flexiona los codos hasta una profundidad cómoda y empuja las barras hacia abajo para subir.'),
        ('Flexiones de brazos', 'Pecho', 'Peso corporal', 'Apoya las manos algo más abiertas que los hombros y baja el cuerpo en bloque antes de empujar el suelo.'),
        ('Flexiones en pared', 'Pecho', 'Pared', 'Apoya las manos a la altura del pecho, acerca el cuerpo a la pared y empuja para volver.'),
        ('Press de pecho en máquina', 'Pecho', 'Máquina de press de pecho', 'Ajusta el asiento para que los agarres queden a la altura del pecho. Empuja al frente y regresa con control.'),
        ('Cruce de poleas', 'Pecho', 'Poleas', 'Desde una posición de brazos abiertos, acerca las manos delante del pecho y vuelve a abrirlas despacio.'),
        ('Press de suelo con mancuernas', 'Pecho', 'Mancuernas', 'Túmbate boca arriba, empuja las mancuernas hacia el techo y baja hasta que los brazos toquen suavemente el suelo.'),

        -- Hombros
        ('Press militar con barra', 'Hombros', 'Barra', 'Desde la parte alta del pecho, eleva la barra sobre la cabeza sin arquear la espalda y vuelve a bajar.'),
        ('Press sentado con mancuernas', 'Hombros', 'Mancuernas y banco con respaldo', 'Con la espalda apoyada, empuja las mancuernas desde los hombros hacia arriba y baja despacio.'),
        ('Elevaciones laterales', 'Hombros', 'Mancuernas', 'Eleva los brazos hacia los lados hasta la altura de los hombros y bájalos sin balancear el cuerpo.'),
        ('Elevaciones frontales alternas', 'Hombros', 'Mancuernas', 'Sube una mancuerna al frente hasta la altura del hombro, bájala y alterna de brazo.'),
        ('Aperturas inversas con mancuernas', 'Hombros', 'Mancuernas', 'Inclina el torso desde la cadera, abre los brazos hacia los lados y vuelve a acercarlos bajo el pecho.'),
        ('Tirón a la cara', 'Hombros', 'Polea y cuerda', 'Tira de la cuerda hacia la cara separando sus extremos y regresa con control.'),
        ('Elevación lateral con banda', 'Hombros', 'Banda elástica', 'Pisa un extremo de la banda y eleva el brazo del mismo lado sin encoger el hombro.'),
        ('Deslizamientos en pared', 'Hombros', 'Pared', 'Apoya los antebrazos en la pared y deslízalos hacia arriba y hacia abajo sin arquear la zona lumbar.'),
        ('Elevaciones en Y boca abajo', 'Hombros', 'Peso corporal', 'Túmbate boca abajo con los brazos en Y, eleva ligeramente las manos y vuelve a apoyarlas.'),
        ('Flexiones en pica', 'Hombros', 'Peso corporal', 'Con las caderas elevadas, flexiona los codos acercando la cabeza al suelo sin apoyarla y empuja para subir.'),

        -- Espalda
        ('Dominadas', 'Espalda', 'Barra de dominadas', 'Con las palmas hacia delante, acerca el pecho a la barra sin impulso y desciende con control.'),
        ('Jalón al pecho', 'Espalda', 'Polea alta', 'Sujeta la barra y dirige los codos hacia abajo hasta acercarla a la parte alta del pecho. Regresa despacio.'),
        ('Remo con barra', 'Espalda', 'Barra', 'Inclina el torso desde las caderas, acerca la barra al abdomen y extiende los brazos sin mover el tronco.'),
        ('Remo a una mano', 'Espalda', 'Mancuerna y banco plano', 'Apoya una mano en el banco y lleva la mancuerna hacia la cadera con el otro brazo. Repite al otro lado.'),
        ('Remo sentado en polea', 'Espalda', 'Polea baja', 'Desde una posición sentada, lleva el agarre hacia el abdomen y extiende los brazos sin balancearte.'),
        ('Remo con banda', 'Espalda', 'Banda elástica', 'Con la banda sujeta a un anclaje firme, lleva los codos hacia atrás y vuelve a extender los brazos.'),
        ('Jalón con brazos extendidos', 'Espalda', 'Polea alta', 'Mantén una ligera flexión de codos y baja la barra en arco hasta los muslos. Regresa despacio.'),
        ('Remo invertido', 'Espalda', 'Barra fija baja', 'Con el cuerpo alineado bajo la barra, acerca el pecho a ella y vuelve a extender los brazos.'),
        ('Aperturas en T boca abajo', 'Espalda', 'Peso corporal', 'Túmbate boca abajo con los brazos en cruz y levántalos ligeramente acercando los omóplatos. Baja con control.'),
        ('Remo en máquina con apoyo', 'Espalda', 'Máquina de remo', 'Apoya el pecho en el soporte, acerca los agarres hacia el torso y regresa sin despegarte del apoyo.'),

        -- Piernas
        ('Sentadilla con peso corporal', 'Piernas', 'Peso corporal', 'Flexiona las rodillas y las caderas manteniendo los pies apoyados. Empuja el suelo para volver a levantarte.'),
        ('Sentadilla con barra', 'Piernas', 'Barra y soporte', 'Coloca la barra sobre la parte alta de la espalda, baja con control y vuelve a subir manteniendo el torso estable.'),
        ('Sentadilla de copa', 'Piernas', 'Mancuerna', 'Sostén una mancuerna junto al pecho, desciende entre las piernas y vuelve a la posición inicial.'),
        ('Zancadas hacia atrás', 'Piernas', 'Peso corporal', 'Da un paso atrás, flexiona ambas rodillas y vuelve a juntar los pies. Alterna las piernas.'),
        ('Zancadas laterales', 'Piernas', 'Peso corporal', 'Da un paso lateral y lleva las caderas hacia atrás sobre la pierna que se flexiona. Regresa al centro y cambia de lado.'),
        ('Prensa de piernas', 'Piernas', 'Prensa', 'Mantén la pelvis apoyada, acerca la plataforma flexionando las rodillas y empuja sin bloquearlas.'),
        ('Extensión de rodillas en máquina', 'Piernas', 'Máquina de extensiones', 'Alinea las rodillas con el eje de la máquina y eleva el rodillo extendiendo las piernas. Baja despacio.'),
        ('Curl femoral sentado', 'Piernas', 'Máquina de curl femoral', 'Flexiona las rodillas para llevar el rodillo hacia abajo y regresa con control.'),
        ('Elevación de talones de pie', 'Piernas', 'Peso corporal', 'Eleva los talones manteniendo el apoyo en la parte delantera de los pies y baja lentamente.'),
        ('Sentadilla isométrica en pared', 'Piernas', 'Pared', 'Apoya la espalda en la pared, deslízate hasta una altura cómoda y mantén la posición antes de subir.'),

        -- Glúteos
        ('Puente de glúteos', 'Glúteos', 'Peso corporal', 'Túmbate boca arriba con las rodillas flexionadas, eleva las caderas hasta alinear el tronco con los muslos y baja.'),
        ('Puente de glúteos a una pierna', 'Glúteos', 'Peso corporal', 'Eleva un pie y empuja el suelo con el otro para subir las caderas sin girar la pelvis. Cambia de lado.'),
        ('Empuje de cadera con barra', 'Glúteos', 'Barra y banco plano', 'Apoya la parte alta de la espalda en el banco y eleva la barra sobre la cadera hasta alinear el tronco y los muslos.'),
        ('Patada de glúteo en cuadrupedia', 'Glúteos', 'Peso corporal', 'Apoya manos y rodillas y eleva un muslo hacia atrás con la rodilla flexionada. Mantén la pelvis estable y alterna.'),
        ('Abducción de cadera de lado', 'Glúteos', 'Peso corporal', 'Túmbate de lado y eleva la pierna superior sin girar el tronco. Baja despacio y cambia de lado.'),
        ('Pasos laterales con banda', 'Glúteos', 'Banda elástica', 'Coloca la banda por encima de las rodillas, flexiona ligeramente las piernas y da pasos laterales manteniendo la tensión.'),
        ('Peso muerto rumano con mancuernas', 'Glúteos', 'Mancuernas', 'Lleva la cadera hacia atrás con las rodillas ligeramente flexionadas y las mancuernas cerca de las piernas. Extiende la cadera para subir.'),
        ('Subida al cajón', 'Glúteos', 'Cajón estable', 'Apoya un pie entero en el cajón y empuja con esa pierna para subir. Baja con control y cambia de pierna.'),
        ('Apertura de rodillas de lado', 'Glúteos', 'Banda elástica', 'De lado, con las rodillas flexionadas y la banda sobre ellas, separa las rodillas sin despegar los pies ni girar la pelvis.'),
        ('Extensión de cadera en polea', 'Glúteos', 'Polea baja y tobillera', 'Con la tobillera ajustada, lleva la pierna hacia atrás sin inclinar el torso y regresa despacio. Repite al otro lado.'),

        -- Abdomen
        ('Plancha frontal', 'Abdomen', 'Peso corporal', 'Apoya los antebrazos y las puntas de los pies. Mantén el cuerpo alineado mientras respiras con normalidad.'),
        ('Plancha lateral', 'Abdomen', 'Peso corporal', 'Apoya el antebrazo bajo el hombro y eleva las caderas para alinear el cuerpo de lado. Repite del otro lado.'),
        ('Encogimiento abdominal', 'Abdomen', 'Peso corporal', 'Túmbate boca arriba con las rodillas flexionadas, eleva los hombros sin tirar del cuello y baja despacio.'),
        ('Encogimiento inverso', 'Abdomen', 'Peso corporal', 'Con las rodillas flexionadas sobre la cadera, eleva ligeramente la pelvis acercando las rodillas al pecho y vuelve a apoyarla.'),
        ('Bicho muerto', 'Abdomen', 'Peso corporal', 'Boca arriba, extiende a la vez un brazo y la pierna contraria sin arquear la espalda. Vuelve y alterna.'),
        ('Escaladores', 'Abdomen', 'Peso corporal', 'Desde una plancha con brazos extendidos, acerca una rodilla al pecho y alterna sin elevar la cadera.'),
        ('Bicicleta abdominal', 'Abdomen', 'Peso corporal', 'Boca arriba, acerca un hombro a la rodilla opuesta mientras extiendes la otra pierna. Alterna con control.'),
        ('Plancha con toque de hombros', 'Abdomen', 'Peso corporal', 'En plancha alta, toca el hombro contrario con una mano y vuelve a apoyarla. Alterna evitando girar la pelvis.'),
        ('Press Pallof', 'Abdomen', 'Banda elástica', 'De lado a un anclaje firme, aleja las manos del pecho sin dejar que la banda gire el tronco. Cambia de lado.'),
        ('Elevación de rodillas en barra', 'Abdomen', 'Barra de dominadas', 'En suspensión, acerca las rodillas al pecho y desciende lentamente sin balancearte.'),

        -- Bíceps
        ('Curl con barra', 'Bíceps', 'Barra', 'Con las palmas hacia arriba, flexiona los codos y eleva la barra sin impulsar el torso. Baja con control.'),
        ('Curl alterno con mancuernas', 'Bíceps', 'Mancuernas', 'Flexiona un codo girando la palma hacia arriba, baja la mancuerna y cambia de brazo.'),
        ('Curl martillo', 'Bíceps', 'Mancuernas', 'Mantén las palmas enfrentadas mientras flexionas los codos y bajas las mancuernas.'),
        ('Curl concentrado', 'Bíceps', 'Mancuerna y banco plano', 'En posición sentada, apoya el brazo en la cara interna del muslo y flexiona el codo. Baja despacio y cambia de brazo.'),
        ('Curl en banco inclinado', 'Bíceps', 'Mancuernas y banco inclinado', 'Con la espalda apoyada y los brazos a los lados, flexiona los codos sin adelantar los hombros y vuelve a bajar.'),
        ('Curl con banda', 'Bíceps', 'Banda elástica', 'Pisa la banda, toma los extremos con las palmas hacia arriba y flexiona los codos manteniéndolos cerca del torso.'),
        ('Curl en polea baja', 'Bíceps', 'Polea baja', 'Sujeta el agarre con las palmas hacia arriba y acércalo a los hombros sin mover los codos hacia delante.'),
        ('Curl predicador', 'Bíceps', 'Barra Z y banco predicador', 'Apoya los brazos en el banco, eleva la barra flexionando los codos y desciende sin dejar caer el peso.'),
        ('Dominadas con agarre supino', 'Bíceps', 'Barra de dominadas', 'Con las palmas orientadas hacia ti, flexiona los codos para subir hacia la barra y baja sin balancearte.'),
        ('Curl con resistencia manual', 'Bíceps', 'Peso corporal', 'Flexiona un codo mientras la otra mano ofrece resistencia suave sobre el antebrazo. Regresa despacio y cambia de brazo.'),

        -- Tríceps
        ('Extensión de tríceps con cuerda', 'Tríceps', 'Polea y cuerda', 'Mantén los codos junto al torso y empuja la cuerda hacia abajo separando sus extremos. Regresa con control.'),
        ('Extensión de tríceps con barra en polea', 'Tríceps', 'Polea alta', 'Sujeta la barra con las palmas hacia abajo y extiende los codos sin mover los brazos hacia atrás. Regresa despacio.'),
        ('Extensión sobre la cabeza con mancuerna', 'Tríceps', 'Mancuerna', 'Sujeta la mancuerna con ambas manos sobre la cabeza, flexiona los codos para bajarla detrás de la cabeza y vuelve a extenderlos.'),
        ('Patada de tríceps con mancuerna', 'Tríceps', 'Mancuerna', 'Inclina el torso y mantén el brazo junto al cuerpo. Extiende el codo hacia atrás y vuelve a flexionarlo. Cambia de lado.'),
        ('Press de banca con agarre cerrado', 'Tríceps', 'Barra y banco plano', 'Con las manos al ancho de los hombros, baja la barra manteniendo los codos cerca del cuerpo y empuja hacia arriba.'),
        ('Flexiones con agarre estrecho', 'Tríceps', 'Peso corporal', 'Coloca las manos bajo los hombros y baja el cuerpo en bloque con los codos cerca del torso. Empuja para subir.'),
        ('Extensión de tríceps en pared', 'Tríceps', 'Pared', 'Apoya las manos en la pared y flexiona los codos acercando los antebrazos a ella. Extiende los codos para volver.'),
        ('Extensión de tríceps con banda', 'Tríceps', 'Banda elástica', 'Con la banda sujeta a un anclaje alto y firme, estira los codos junto al cuerpo y regresa lentamente.'),
        ('Press francés con barra Z', 'Tríceps', 'Barra Z y banco plano', 'Túmbate en el banco con la barra sobre los hombros, flexiona los codos para acercarla detrás de la cabeza y vuelve a extenderlos.'),
        ('Extensión de tríceps en máquina', 'Tríceps', 'Máquina de tríceps', 'Ajusta el asiento y apoya los brazos en el soporte. Extiende los codos contra la resistencia y vuelve con control.')
)
INSERT INTO public.exercises (name, muscle_group, equipment, instructions)
SELECT c.name, c.muscle_group, c.equipment, c.instructions
FROM catalogo AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM public.exercises AS e
    WHERE lower(trim(e.name)) = lower(trim(c.name))
      AND lower(trim(e.muscle_group)) = lower(trim(c.muscle_group))
);
