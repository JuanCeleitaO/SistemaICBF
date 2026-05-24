
CREATE DATABASE bienestarfamiliar;
\c bienestarfamiliar;


CREATE TABLE Departamento (
    id_departamento SMALLINT NOT NULL,
    nombre_departamento VARCHAR(25) NOT NULL
);

CREATE TABLE Ciudad (
    id_ciudad SMALLINT,
    nombre_ciudad VARCHAR(25) NOT NULL,
    fk_departamento SMALLINT NOT NULL
);

CREATE TABLE TipoDocumento (
    id_tipodocumento SMALLINT PRIMARY KEY,
    nombre_tipodocumento VARCHAR(25) NOT NULL
);

CREATE TABLE TipoActividad (
    id_tipoactividad SMALLINT NOT NULL,
    nombre_actividad VARCHAR(25) NOT NULL
);

CREATE TABLE ActividadRealizada(
   id_actividadrealizada smallint,
   nombre_actividadrealizada varchar(35),
   fk_tipoactividad smallint
);

CREATE TABLE TipoEspecialidad (
    id_especialidad SMALLINT,
    nombre_especialidad VARCHAR(25) NOT NULL
);

CREATE TABLE TipoParentesco (
    id_tipoparentesco SMALLINT NOT NULL,
    nombre_parentesco VARCHAR(25) NOT NULL
);

CREATE TABLE TipoEstado (
    id_tipoestado SMALLINT PRIMARY KEY,
    nombre_estado VARCHAR(25) NOT NULL
);

CREATE TABLE Usuario(
    id_usuario INTEGER,
    contrasenia TEXT not null,
    fk_persona INTEGER,
    fk_estado SMALLINT
);

CREATE TABLE Persona (
    id_persona INTEGER,
    nombre_completo VARCHAR(25) NOT NULL,
    apellido_completo VARCHAR(25) NOT NULL,
    fk_tipodocumento SMALLINT NOT NULL,
    numero_identificacion VARCHAR(12) NOT NULL,
    fecha_expedicion DATE,
    fk_ciudadexpedicion SMALLINT,
    fecha_nacimiento DATE NOT NULL,
    sexo CHAR(1) NOT NULL,
    telefono VARCHAR(11),
    correo_electronico VARCHAR(45),
    fk_ciudadnacimiento SMALLINT NOT NULL,
    fk_ciudadresidencia SMALLINT NOT NULL,
    fk_estado SMALLINT NOT NULL
);

CREATE TABLE MadreSustituta (
    id_madresustituta INTEGER,
    descripcion TEXT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    fk_estado SMALLINT NOT NULL,
    fk_persona INTEGER NOT NULL
);

CREATE TABLE RedApoyo (
    id_redapoyo INTEGER,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    fk_persona INTEGER NOT NULL,
    fk_madresustituta INTEGER NOT NULL,
    fk_estado SMALLINT
);

CREATE TABLE Hogar (
    id_hogar INTEGER,
    fecha_registro DATE NOT NULL,
    fecha_final DATE,
    fk_ciudad SMALLINT NOT NULL,
    barrio VARCHAR(30) NOT NULL,
    direccion VARCHAR(30) NOT NULL,
    estrato SMALLINT NOT NULL,
    num_habitaciones SMALLINT NOT NULL,
    descripcion TEXT NOT NULL,
    fk_estado SMALLINT NOT NULL,
    fk_madresustituta INTEGER NOT NULL
);

CREATE TABLE Ninio (
    id_ninio INTEGER,
    descripcion TEXT NOT NULL,
    barrio VARCHAR(35) NOT NULL,
    direccion TEXT NOT NULL,
    estrato SMALLINT NOT NULL,
    peso DECIMAL(5,2) NOT NULL,
    estatura DECIMAL(5,2) NOT NULL,
    fecha_registro DATE NOT NULL,
    fecha_salida DATE,
    motivo TEXT,
    fk_estado smallint NOT NULL,
    fk_persona INTEGER NOT NULL
);

CREATE TABLE RelacionFamiliar(
     fk_ninio INTEGER not null,
     fk_parentesco INTEGER not null,
     convivencia BOOLEAN NOT NULL,
     padre_biologico BOOLEAN NOT NULL,
     tutor_legal BOOLEAN NOT NULL,
     fk_estado SMALLINT not null
);

CREATE TABLE Parentesco (
    id_parentesco INTEGER,
    fk_tipoparentesco SMALLINT NOT NULL,    
    observaciones TEXT,
    fk_persona INTEGER NOT NULL,
    fk_estado SMALLINT not null
 
);

CREATE TABLE Vinculo (
    id_vinculo INTEGER,
    fk_madresustituta INTEGER NOT NULL,
    fk_ninio INTEGER NOT NULL,
    fecha_ingreso DATE NOT NULL,
    fecha_salida DATE,
    altura_final DECIMAL(5,2),
    peso_ingreso DECIMAL(5,2),
    peso_final DECIMAL(5,2),
    fk_estado SMALLINT not null
);

CREATE TABLE Comportamiento (
    id_comportamiento INTEGER,
    fecha_registro DATE NOT NULL,
    descripcion TEXT NOT NULL,
    observaciones TEXT,
    fk_ninio INTEGER NOT NULL
);

CREATE TABLE CitasMedicas(
    id_citamedica integer,
    fecha_cita date not null,
    nombre_doctor varchar(45) not null,
    descripcion TEXT not null,
    observaciones TEXT,
    asitio BOOLEAN, 
    fk_ninio INTEGER not null,
    fk_especialidad SMALLINT,
    fk_estado SMALLINT not null
);

CREATE TABLE Medicamentos (
    id_medicamento INTEGER,
    nombre VARCHAR(35) NOT NULL,
    descripcion TEXT,
    dosificacion INTEGER NOT NULL,
    frecuencia INTEGER NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    observaciones TEXT,
    fk_estado SMALLINT NOT NULL,
    fk_ninio INTEGER NOT NULL
);

CREATE TABLE Actividades (
    id_actividad INTEGER,
    fk_actividadrealizada smallint,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    nombre_encargado VARCHAR(35) NOT NULL,
    descripcion TEXT NOT NULL,
    observaciones TEXT,
    fk_estado SMALLINT NOT NULL,
    fk_ninio INTEGER NOT NULL
);

-- llaves primarias

ALTER TABLE Departamento
ADD CONSTRAINT pk_departamento PRIMARY KEY (id_departamento);

ALTER TABLE Ciudad
ADD CONSTRAINT pk_ciudad PRIMARY KEY (id_ciudad);

ALTER TABLE TipoActividad
ADD CONSTRAINT pk_tipoactividad PRIMARY KEY (id_tipoactividad);

ALTER TABLE ActividadRealizada
ADD CONSTRAINT pk_actividadrealizada PRIMARY KEY (id_actividadrealizada);

ALTER TABLE TipoEspecialidad
ADD CONSTRAINT pk_tipoespecialidad PRIMARY KEY (id_especialidad);

ALTER TABLE TipoParentesco
ADD CONSTRAINT pk_tipoparentesco PRIMARY KEY (id_tipoparentesco);

ALTER TABLE Usuario
ADD CONSTRAINT pk_usuario PRIMARY KEY(id_usuario);

ALTER TABLE Persona
ADD CONSTRAINT pk_persona PRIMARY KEY (id_persona);

ALTER TABLE MadreSustituta
ADD CONSTRAINT pk_madresustituta PRIMARY KEY (id_madresustituta);

ALTER TABLE RedApoyo
ADD CONSTRAINT pk_redapoyo PRIMARY KEY (id_redapoyo);

ALTER TABLE Hogar
ADD CONSTRAINT pk_hogar PRIMARY KEY (id_hogar);

ALTER TABLE Ninio
ADD CONSTRAINT pk_ninio PRIMARY KEY (id_ninio);

ALTER TABLE Parentesco
ADD CONSTRAINT pk_parentesco PRIMARY KEY (id_parentesco);

ALTER TABLE RelacionFamiliar 
ADD CONSTRAINT pk_relacionfamiliar PRIMARY KEY(fk_parentesco,fk_ninio);

ALTER TABLE Vinculo
ADD CONSTRAINT pk_vinculo PRIMARY KEY (id_vinculo);

ALTER TABLE Comportamiento
ADD CONSTRAINT pk_comportamiento PRIMARY KEY (id_comportamiento);

ALTER TABLE Medicamentos
ADD CONSTRAINT pk_medicamento PRIMARY KEY (id_medicamento);

ALTER TABLE Actividades
ADD CONSTRAINT pk_actividad PRIMARY KEY (id_actividad);

ALTER TABLE CitasMedicas
ADD CONSTRAINT pk_citamedica primary key(id_citamedica);

-- llaves foraneas

ALTER TABLE Usuario
ADD CONSTRAINT fk_estado_usuario FOREIGN KEY(fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Usuario
ADD CONSTRAINT fk_persona_usuario FOREIGN KEY(fk_persona) REFERENCES Persona(id_persona);

ALTER TABLE Ciudad
ADD CONSTRAINT fk_departamento_ciudad FOREIGN KEY (fk_departamento) REFERENCES Departamento(id_departamento);

ALTER TABLE ActividadRealizada
ADD CONSTRAINT fk_tipoactividad_actividadrealizada FOREIGN KEY (fk_tipoactividad) REFERENCES TipoActividad(id_tipoactividad);

ALTER TABLE Persona
ADD CONSTRAINT fk_tipodocumento_persona FOREIGN KEY (fk_tipodocumento) REFERENCES TipoDocumento(id_tipodocumento);

ALTER TABLE Persona
ADD CONSTRAINT fk_ciudadexpedicion_persona FOREIGN KEY (fk_ciudadexpedicion) REFERENCES Ciudad(id_ciudad);

ALTER TABLE Persona
ADD CONSTRAINT fk_ciudadnacimiento_persona FOREIGN KEY (fk_ciudadnacimiento) REFERENCES Ciudad(id_ciudad);

ALTER TABLE Persona
ADD CONSTRAINT fk_ciudadresidencia_persona FOREIGN KEY (fk_ciudadresidencia) REFERENCES Ciudad(id_ciudad);

ALTER TABLE Persona
ADD CONSTRAINT fk_estado_persona FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE MadreSustituta
ADD CONSTRAINT fk_estado_madresustituta FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE MadreSustituta
ADD CONSTRAINT fk_persona_madresustituta FOREIGN KEY (fk_persona) REFERENCES Persona(id_persona);

ALTER TABLE RedApoyo
ADD CONSTRAINT fk_estado_redapoyo FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE RedApoyo
ADD CONSTRAINT fk_persona_redapoyo FOREIGN KEY (fk_persona) REFERENCES Persona(id_persona);

ALTER TABLE RedApoyo
ADD CONSTRAINT fk_madresustituta_redapoyo FOREIGN KEY (fk_madresustituta) REFERENCES MadreSustituta(id_madresustituta);

ALTER TABLE Hogar
ADD CONSTRAINT fk_ciudad_hogar FOREIGN KEY (fk_ciudad) REFERENCES Ciudad(id_ciudad);

ALTER TABLE Hogar
ADD CONSTRAINT fk_estado_hogar FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Hogar
ADD CONSTRAINT fk_madresustituta_hogar FOREIGN KEY (fk_madresustituta) REFERENCES MadreSustituta(id_madresustituta);

ALTER TABLE Ninio
ADD CONSTRAINT fk_estado_ninio FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Ninio
ADD CONSTRAINT fk_persona_ninio FOREIGN KEY (fk_persona) REFERENCES Persona(id_persona);

ALTER TABLE Parentesco
ADD CONSTRAINT fk_tipoparentesco_parentesco FOREIGN KEY (fk_tipoparentesco) REFERENCES TipoParentesco(id_tipoparentesco);

ALTER TABLE Parentesco
ADD CONSTRAINT fk_persona_parentesco FOREIGN KEY (fk_persona) REFERENCES Persona(id_persona);

ALTER TABLE Parentesco 
ADD CONSTRAINT fk_estado_parentesco FOREIGN KEY(fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE RelacionFamiliar
ADD CONSTRAINT fk_relacionfamiliar_parentesco FOREIGN KEY (fk_parentesco) REFERENCES Parentesco(id_parentesco);

ALTER TABLE RelacionFamiliar
ADD CONSTRAINT fk_relacionfamiliar_ninio FOREIGN KEY (fk_ninio) REFERENCES Ninio(id_ninio);

ALTER TABLE RelacionFamiliar
ADD CONSTRAINT fk_estado_relacionfamiliar FOREIGN KEY(fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Vinculo
ADD CONSTRAINT fk_madresustituta_vinculo FOREIGN KEY (fk_madresustituta) REFERENCES MadreSustituta(id_madresustituta);

ALTER TABLE Vinculo
ADD CONSTRAINT fk_ninio_vinculo FOREIGN KEY (fk_ninio) REFERENCES Ninio(id_ninio);

ALTER TABLE Vinculo
ADD CONSTRAINT fk_estado_vinculo FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Comportamiento
ADD CONSTRAINT fk_ninio_comportamiento FOREIGN KEY (fk_ninio) REFERENCES Ninio(id_ninio);

ALTER TABLE CitasMedicas
ADD CONSTRAINT fk_ninio_citamedica FOREIGN KEY(fk_ninio) REFERENCES Ninio(id_ninio);

ALTER TABLE CitasMedicas
ADD CONSTRAINT fk_estado_citamedica FOREIGN KEY(fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE CitasMedicas
ADD CONSTRAINT fk_tipoespecialidad_citamedica FOREIGN KEY(fk_especialidad) REFERENCES TipoEspecialidad(id_especialidad);

ALTER TABLE Medicamentos
ADD CONSTRAINT fk_estado_medicamentos FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Medicamentos
ADD CONSTRAINT fk_ninio_medicamentos FOREIGN KEY (fk_ninio) REFERENCES Ninio(id_ninio);

ALTER TABLE Actividades
ADD CONSTRAINT fk_actividadrealizada_actividades FOREIGN KEY (fk_actividadrealizada) REFERENCES ActividadRealizada(id_actividadrealizada);

ALTER TABLE Actividades
ADD CONSTRAINT fk_estado_actividades FOREIGN KEY (fk_estado) REFERENCES TipoEstado(id_tipoestado);

ALTER TABLE Actividades
ADD CONSTRAINT fk_ninio_actividades FOREIGN KEY (fk_ninio) REFERENCES Ninio(id_ninio);


-- INSERCION DE DATOS
INSERT INTO Departamento (id_departamento, nombre_departamento) VALUES
    (1, 'Amazonas'),
    (2, 'Antioquia'),
    (3, 'Arauca'),
    (4, 'Atlantico'),
    (5, 'Bolivar'),
    (6, 'Boyaca'),
    (7, 'Caldas'),
    (8, 'Caqueta'),
    (9, 'Casanare'),
    (10, 'Cauca'),
    (11, 'Cesar'),
    (12, 'Choco'),
    (13, 'Cordoba'),
    (14, 'Cundinamarca'),
    (15, 'Guainia'),
    (16, 'Guaviare'),
    (17, 'Huila'),
    (18, 'La Guajira'),
    (19, 'Magdalena'),
    (20, 'Meta'),
    (21, 'Narino'),
    (22, 'Norte de Santander'),
    (23, 'Putumayo'),
    (24, 'Quindio'),
    (25, 'Risaralda'),
    (26, 'San Andres y Providencia'),
    (27, 'Santander'),
    (28, 'Sucre'),
    (29, 'Tolima'),
    (30, 'Valle del Cauca'),
    (31, 'Vaupes'),
    (32, 'Vichada');

-- insercion de las ciudades

INSERT INTO Ciudad (id_ciudad, nombre_ciudad, fk_departamento) VALUES
    (1, 'Leticia', 1),
    (2, 'El Encanto', 1),
    (3, 'La Chorrera', 1),
    (4, 'La Pedrera', 1),
    (5, 'La Victoria', 1),
    (6, 'Miriti - Parana', 1),
    (7, 'Puerto Alegria', 1),
    (8, 'Puerto Arica', 1),
    (9, 'Puerto Narino', 1),
    (10, 'Puerto Santander', 1),
    (11, 'Tarapaca', 1),

    (12, 'Medellin', 2),
    (13, 'Abejorral', 2),
    (14, 'Abriaqui', 2),
    (15, 'Alejandria', 2),
    (16, 'Amaga', 2),
    (17, 'Amalfi', 2),
    (18, 'Andes', 2),
    (19, 'Angelopolis', 2),
    (20, 'Angostura', 2),
    (21, 'Anori', 2),
    (22, 'Anza', 2),
    (23, 'Apartado', 2),
    (24, 'Arboletes', 2),
    (25, 'Argelia', 2),
    (26, 'Armenia', 2),
    (27, 'Barbosa', 2),
    (28, 'Bello', 2),
    (29, 'Betania', 2),
    (30, 'Betulia', 2),

    (31, 'Barranquilla', 4),
    (32, 'Baranoa', 4),
    (33, 'Campo de la Cruz', 4),
    (34, 'Candelaria', 4),
    (35, 'Galapa', 4),
    (36, 'Juan de Acosta', 4),
    (37, 'Luruaco', 4),
    (38, 'Malambo', 4),
    (39, 'Manati', 4),
    (40, 'Palmar de Varela', 4),
    (41, 'Piojo', 4),
    (42, 'Polonuevo', 4),
    (43, 'Ponedera', 4),
    (44, 'Puerto Colombia', 4),
    (45, 'Repelon', 4),
    (46, 'Sabanagrande', 4),
    (47, 'Sabanalarga', 4),
    (48, 'Santa Lucia', 4),
    (49, 'Santo Tomas', 4),
    (50, 'Soledad', 4),
    (51, 'Suan', 4),
    (52, 'Tubara', 4),
    (53, 'Usiacuri', 4),
    (54, 'Bogota', 14),
    (55, 'Florencia', 8),
    (56, 'Albania', 8),
    (57, 'Belen de los Andaquies', 8),
    (58, 'Cartagena del Chaira', 8),
    (59, 'Curillo', 8),
    (60, 'El Doncello', 8),
    (61, 'El Paujil', 8),
    (62, 'La Montanita', 8),
    (63, 'Milan', 8),
    (64, 'Morelia', 8),
    (65, 'Puerto Rico', 8),
    (66, 'San Jose del Fragua', 8),
    (67, 'San Vicente del Caguan', 8),
    (68, 'Solano', 8),
    (69, 'Solita', 8),
    (70, 'Valparaiso', 8);

-- insercion tipo documento

INSERT INTO TipoDocumento (id_tipodocumento, nombre_tipodocumento) VALUES
    (1, 'Cedula de Ciudadania'),
    (2, 'Tarjeta de Identidad'),
    (3, 'Cedula de Extranjeria'),
    (4, 'Pasaporte'),
    (5, 'Registro Civil');

-- insercion tipo actividad
INSERT INTO TipoActividad (id_tipoactividad, nombre_actividad) VALUES
    (1, 'Deportiva'),
    (2, 'Cultural'),
    (3, 'Recreativa'),
    (4, 'Academica'),
    (5, 'Social'),
    (6,'Ocio');

--Insercion de actividad realizada

INSERT INTO ActividadRealizada (id_actividadrealizada, nombre_actividadrealizada, fk_tipoactividad) VALUES
    (1, 'Futbol', 1),
    (2, 'Baloncesto', 1),
    (3, 'Natacion', 1),
    (4, 'Atletismo', 1),
    (5, 'Ciclismo', 1),

    (6, 'Teatro', 2),
    (7, 'Danza Folklorica', 2),
    (8, 'Pintura', 2),
    (9, 'Cine Club', 2),

    (10, 'Senderismo', 3),
    (11, 'Camping', 3),
    (12, 'Juegos de Mesa', 3),

    (13, 'Concurso de Matematicas', 4),
    (14, 'Olimpiada de Fisica', 4),
    (15, 'Feria de Ciencias', 4),

    (16, 'Voluntariado', 5),
    (17, 'Encuentro de Lideres', 5),

    (18, 'Dar un paseo',6),
    (19, 'Ir al rio',6),
    (20, 'Visita familiar',6);

-- insercion tipo especialidad medica

INSERT INTO TipoEspecialidad (id_especialidad, nombre_especialidad) VALUES
    (1, 'Pediatria'),
    (2, 'Neurologia'),
    (3, 'Cardiologia'),
    (4, 'Endocrinologia'),
    (5, 'Dermatologia'),
    (6, 'Neonatologia'),
    (7, 'Neumologia'),
    (8, 'Oncologia'),
    (9, 'Oftalmologia'),
    (10, 'Otorrinolaringologia'),
    (11, 'Psiquiatria'),
    (12, 'Rehabilitacion Infantil'),
    (13, 'Ortopedia'),
    (14, 'Alergologia'),
    (15, 'Nutricion Infantil'),
    (16, 'Fisioterapia');

-- insercion tipo de parentesco

INSERT INTO TipoParentesco (id_tipoparentesco, nombre_parentesco) VALUES
    (1, 'Padre'),
    (2, 'Madre'),
    (3, 'Abuelo'),
    (4, 'Abuela'),
    (5, 'Tio'),
    (6, 'Tia'),
    (7, 'Padrastro'),
    (8, 'Madrastra'),
    (9, 'Amigo de la Familia'),
    (10, 'Otro');

-- insercion de tipo de estado

INSERT INTO TipoEstado (id_tipoestado, nombre_estado) VALUES
    (1, 'Activo'),
    (2, 'Inactivo'),
    (3, 'Pendiente'),
    (4, 'Suspendido'),
    (5, 'Finalizado'),
    (6, 'Cancelado'),
    (7, 'Bloqueado'),
    (8, 'Vencido');


-- insercion de 10 personas que son madres sustitutas
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (1, 'Maria Fernanda', 'Gomez Lopez', 1, '1023456789', '2010-05-15', 12, '1985-07-12', 'F', '3001234567', 'maria.fernanda@gmail.com', 12, 12, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (2, 'Ana Isabel', 'Rodriguez Perez', 1, '1034567890', '2015-03-10', 31, '1978-09-20', 'F', '3102345678', 'ana.isabel@gmail.com', 31, 31, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (3, 'Lucia Patricia', 'Martinez Rojas', 1, '1045678901', '2012-11-25', 54, '1990-02-15', 'F', '3203456789', 'lucia.patricia@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (4, 'Claudia Andrea', 'Sanchez Torres', 1, '1056789012', '2017-07-30', 40, '1982-04-10', 'F', '3014567890', 'claudia.sanchez@gmail.com', 40, 40, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (5, 'Diana Carolina', 'Ramirez Ortiz', 1, '1067890123', '2019-01-15', 16, '1970-08-05', 'F', '3025678901', 'diana.carolina@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (6, 'Patricia Elena', 'Garcia Romero', 1, '1078901234', '2011-04-20', 36, '1988-12-18', 'F', '3036789012', 'patricia.garcia@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (7, 'Sandra Milena', 'Hernandez Vera', 1, '1089012345', '2018-09-25', 48, '1985-03-22', 'F', '3047890123', 'sandra.hernandez@gmail.com', 48, 48, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (8, 'Marcela Lucia', 'Morales Ruiz', 1, '1090123456', '2016-02-12', 65, '1975-06-30', 'F', '3058901234', 'marcela.morales@gmail.com', 65, 65, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (9, 'Liliana Isabel', 'Mendoza Gil', 1, '1101234567', '2013-06-10', 22, '1993-10-25', 'F', '3069012345', 'liliana.mendoza@gmail.com', 22, 22, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (10, 'Gloria Estela', 'Jimenez Quintero', 1, '1112345678', '2014-12-05', 19, '1979-11-14', 'F', '3070123456', 'gloria.jimenez@gmail.com', 19, 19, 1);

-- insercion de 10 personas que van a ser red de apoyo para una madre sustituta.
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (11, 'Laura Cristina', 'Vasquez Gomez', 1, '1123456789', '2012-07-15', 42, '1990-11-30', 'F', '3009876543', 'laura.cristina@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (12, 'Carolina Maria', 'Cordoba Perez', 1, '1134567890', '2015-03-10', 54, '1984-04-20', 'F', '3102345678', 'carolina.maria@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (13, 'Silvia Elena', 'Castro Sanchez', 1, '1145678901', '2011-10-05', 36, '1986-08-12', 'F', '3203456789', 'silvia.castro@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (14, 'Margarita Lucia', 'Paredes Ruiz', 1, '1156789012', '2019-01-15', 16, '1987-09-11', 'F', '3014567890', 'margarita.paredes@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (15, 'Patricia Beatriz', 'Cano Rodriguez', 1, '1167890123', '2018-12-01', 16, '1980-02-25', 'F', '3025678901', 'patricia.cano@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (16, 'Esther Juliana', 'Torres Martinez', 1, '1178901234', '2017-07-30', 65, '1979-11-12', 'F', '3036789012', 'esther.torres@gmail.com', 65, 65, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (17, 'Rosa Elena', 'Mendez Arce', 1, '1189012345', '2020-09-10', 21, '1993-05-25', 'F', '3047890123', 'rosa.mendez@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (18, 'Veronica Isabel', 'Gonzalez Quintero', 1, '1190123456', '2015-04-20', 48, '1976-10-30', 'F', '3058901234', 'veronica.gonzalez@gmail.com', 48, 48, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (19, 'Lucia Maria', 'Sanchez Diaz', 1, '1201234567', '2013-05-15', 40, '1992-07-19', 'F', '3069012345', 'lucia.sanchez@gmail.com', 40, 40, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (20, 'Gloria Mercedes', 'Jimenez Herrera', 1, '1212345678', '2019-12-05', 43, '1981-04-10', 'F', '3070123456', 'gloria.jimenez@gmail.com', 43, 43, 1);

-- insercion de 40 personas que van a ser niños y niñas
-- 20 niños
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (21, 'Juan Pablo', 'Gomez', 2, '123456789', '2013-01-01', 42, '2010-01-01', 'M', '3001234567', 'juanpablo@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (22, 'Carlos Eduardo', 'Martinez', 2, '234567890', '2017-02-15', 36, '2011-02-15', 'M', '3002345678', NULL, 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (23, 'David Alejandro', 'Ramirez', 2, '345678901', '2016-03-10', 16, '2010-03-10', 'M', '3003456789', NULL, 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (24, 'Miguel Angel', 'Hernandez', 2, '456789012', '2017-04-20', 54, '2011-04-20', 'M', '3004567890',NULL, 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (25, 'Pedro Javier', 'Lopez', 2, '567890123', '2016-05-25', 43, '2009-05-25', 'M', '3005678901', 'pedrojavier@gmail.com', 43, 43, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (26, 'Luis Felipe', 'Suarez', 2, '678901234', '2015-06-30', 21, '2009-06-30', 'M', '3006789012', 'luisfelipe@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (27, 'Andres Felipe', 'Garcia', 2, '789012345', '2018-07-05', 12, '2010-07-05', 'M', '3007890123', NULL, 12, 12, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (28, 'Juan Esteban', 'Alvarez', 2, '890123456', '2019-08-12', 42, '2010-08-12', 'M', '3008901234', 'juanesteban@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (29, 'Santiago Luis', 'Cordoba', 2, '901234567', '2020-09-15', 54, '2010-09-15', 'M', '3009012345', 'santiagoluis@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (30, 'Felipe Sebastian', 'Rojas', 2, '112345678', '2021-10-10', 36, '2012-10-10', 'M', '3000123456', 'felipesebastian@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (31, 'Tomas Andres', 'Perez', 2, '123450987', '2019-11-20', 65, '2010-11-20', 'M', '3001234098', 'tomasandres@gmail.com', 65, 65, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (32, 'Nicolas Andres', 'Sanchez', 2, '234561098', '2020-12-25', 16, '2010-12-25', 'M', '3002345610', 'nicolasandres@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (33, 'Jose Daniel', 'Torres', 2, '345672109', '2022-01-10', 54, '2008-01-10', 'M', '3003456721', 'josedaniel@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (34, 'Juan Sebastian', 'Paredes', 2, '456783210', '2021-02-18', 43, '2009-02-18', 'M', '3004567832', 'juansebastian@gmail.com', 43, 43, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (35, 'Samuel Enrique', 'Diaz', 2, '567894321', '2019-03-23', 21, '2013-03-23', 'M', '3005678943', 'samuelenrique@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (36, 'Carlos Mario', 'Gomez', 2, '678905432', '2018-04-17', 36, '2012-04-17', 'M', '3006789054', 'carlosmario@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (37, 'Ricardo Andres', 'Figueroa', 2, '789016543', '2020-05-28', 16, '2009-05-28', 'M', '3007890165', 'ricardoandres@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (38, 'Andres Felipe', 'Ortiz', 2, '890127654', '2021-06-15', 42, '2009-06-15', 'M', '3008901276', 'andresfelipe@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (39, 'Santiago Jose', 'Mendoza', 2, '901238765', '2014-07-22', 21, '2011-07-22', 'M', '3009012387', 'santiagojose@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (40, 'Julian Esteban', 'Rivera', 2, '012349876', '2015-08-10', 65, '2022-08-10', 'M', '3000123498', 'julianesteban@gmail.com', 65, 65, 1);

-- 20 niñas
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (41, 'Maria Jose', 'Gonzalez', 2, '123456780', '2016-01-10', 42, '2010-01-10', 'F', '3001234568', 'mariajose@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (42, 'Sofia Isabel', 'Rodriguez', 2, '234567891', '2019-02-25', 36, '2009-02-25', 'F', '3002345679', 'sofiaisabel@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (43, 'Valentina Andrea', 'Hernandez', 2, '345678902', '2021-03-18', 16, '2008-03-18', 'F', '3003456780', 'valentinaandrea@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (44, 'Isabella Maria', 'Martinez', 2, '456789013', '2019-04-25', 54, '2008-04-25', 'F', '3004567891', 'isabellamaria@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (45, 'Camila Sofia', 'Lopez', 2, '567890124', '2017-05-30', 43, '2008-05-30', 'F', '3005678902', 'camilasofia@gmail.com', 43, 43, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (46, 'Juliana Paola', 'Gomez', 2, '678901235', '2016-06-10', 21, '2010-06-10', 'F', '3006789013', 'julianapaola@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (47, 'Margarita Alejandra', 'Suarez', 2, '789012346', '2018-07-15', 12, '2014-07-15', 'F', '3007890124', 'margaritaalejandra@gmail.com', 12, 12, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (48, 'Lucia Fernanda', 'Rojas', 2, '890123457', '2020-08-20', 42, '2013-08-20', 'F', '3008901235', 'luciafernanda@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (49, 'Laura Victoria', 'Sanchez', 2, '901234568', '2016-09-25', 54, '2012-09-25', 'F', '3009012346', 'lauravictoria@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (50, 'Valeria Isabel', 'Perez', 2, '012345679', '2015-10-15', 36, '2011-10-15', 'F', '3000123457', 'valeriaisabel@gmail.com', 36, 36, 1);

INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (51, 'Ana Maria', 'Diaz',2,'1117457488','2019-06-12',36, '2012-10-15', 'F', '3000123457', 'valeriaisabel@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (52, 'Daniela Fernanda', 'Torres', 2, '234561099', '2017-12-01', 16, '2011-12-01', 'F', '3002345611', 'danielafernanda@gmail.com', 16, 16, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (53, 'Paula Andrea', 'Paredes', 2, '345672110', '2016-01-12', 54, '2010-01-12', 'F', '3003456722', 'paulaandrea@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (54, 'Sara Lucia', 'Garcia', 2, '456783211', '2019-02-14', 43, '2010-02-14', 'F', '3004567833', 'saralucia@gmail.com', 43, 43, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (55, 'Alejandra Carolina', 'Diaz', 2, '567894322', '2014-03-22', 21, '2010-03-22', 'F', '3005678944', 'alejandracarolina@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (56, 'Natalia Camila', 'Ortiz', 2, '678905433', '2012-04-10', 36, '2009-04-10', 'F', '3006789055', 'nataliacamila@gmail.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (57, 'Gabriela Sofia', 'Mendoza', 2, '789016544', '2013-05-11', 42, '2008-05-11', 'F', '3007890166', 'gabrielasofia@gmail.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (58, 'Victoria Isabel', 'Rivera', 2, '890127655', '2015-06-09', 21, '2009-06-09', 'F', '3008901277', 'victoriaisabel@gmail.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (59, 'Andrea Milena', 'Figueroa', 2, '901238766', '2016-07-07', 65, '2010-07-07', 'F', '3009012388', 'andreamilena@gmail.com', 65, 65, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (60, 'Diana Carolina', 'Perez', 2, '012349877', '2017-08-15', 54, '2013-08-15', 'F', '3000123499', 'dianacarolina@gmail.com', 54, 54, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
    (61, 'Angie Daniela', 'Sanchez', 2, '123456790', '2016-09-05', 16, '2010-09-05', 'F', '3001234560', 'angiedaniela@gmail.com', 16, 16, 1);

-- insercion de 20 personas que seran 20 parentesco
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(62, 'Carlos Andres', 'Gonzalez Rojas', 1, '1025438765', '2010-06-12', 35, '1987-09-22', 'M', '3209876543', 'carlos.gonzalez@example.com', 35, 35, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(63, 'Maria Fernanda', 'Perez Salazar', 1, '1043298754', '2015-03-08', 18, '1995-11-15', 'F', '3114567890', 'maria.perez@example.com', 18, 18, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(64, 'Juan Sebastian', 'Martinez Ospina', 1, '1032456781', '2012-08-21', 42, '1990-01-10', 'M', '3145678901', 'juan.martinez@example.com', 42, 42, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(65, 'Laura Camila', 'Ramirez Hoyos', 1, '1098765432', '2018-12-01', 27, '1999-04-25', 'F', '3221234567', 'laura.ramirez@example.com', 27, 27, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(66, 'Andres Felipe', 'Moreno Suarez', 1, '1054321987', '2011-05-15', 33, '1985-03-17', 'M', '3004567892', 'andres.moreno@example.com', 33, 33, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(67, 'Diana Carolina', 'Lozano Mejia', 1, '1087654321', '2005-09-19', 12, '1989-07-30', 'F', '3019876543', 'diana.lozano@example.com', 12, 12, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(68, 'Santiago Javier', 'Castano Torres', 1, '1076543210', '2013-02-14', 25, '1980-10-02', 'M', '3123456789', 'santiago.castano@example.com', 25, 25, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(69, 'Juliana Isabel', 'Herrera Quintero', 1, '1023459876', '2008-11-06', 65, '1996-08-11', 'F', '3187654321', 'juliana.herrera@example.com', 65, 65, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(70, 'Felipe Alejandro', 'Zapata Cardona', 1, '1067894321', '2014-10-04', 7, '1982-06-05', 'M', '3054321987', 'felipe.zapata@example.com', 7, 7, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(71, 'Paula Andrea', 'Munoz Restrepo', 1, '1012345678', '2006-07-17', 39, '1979-01-22', 'F', '3009876543', 'paula.munoz@example.com', 39, 39, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(72, 'Camilo Esteban', 'Lopez Gutierrez', 1, '1023987654', '2017-04-23', 4, '1997-03-03', 'M', '3105678910', 'camilo.lopez@example.com', 4, 4, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(73, 'Angie Tatiana', 'Cordoba Navarro', 1, '1091234567', '2010-12-10', 53, '1991-09-19', 'F', '3011234567', 'angie.cordoba@example.com', 53, 53, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(74, 'Jorge Enrique', 'Valencia Alvarez', 1, '1073210987', '2009-01-29', 21, '1983-12-30', 'M', '3117654321', 'jorge.valencia@example.com', 21, 21, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(75, 'Sara Lucia', 'Montoya Jimenez', 1, '1065432198', '2013-06-11', 44, '1994-05-26', 'F', '3156789012', 'sara.montoya@example.com', 44, 44, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(76, 'Daniel Eduardo', 'Rios Beltran', 1, '1039876543', '2007-09-05', 30, '1988-02-14', 'M', '3178901234', 'daniel.rios@example.com', 30, 30, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(77, 'Manuela Sofia', 'Ladino Vargas', 1, '1056789123', '2016-11-18', 2, '1995-06-20', 'F', '3191234567', 'manuela.ladino@example.com', 2, 2, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(78, 'Luis Fernando', 'Cardenas Londono', 1, '1019876543', '2008-03-03', 11, '1981-11-11', 'M', '3006543219', 'luis.cardenas@example.com', 11, 11, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(79, 'Tatiana Milena', 'Giraldo Pena', 1, '1096543212', '2015-08-28', 14, '1993-10-10', 'F', '3023456789', 'tatiana.giraldo@example.com', 14, 14, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(80, 'Mateo Andres', 'Salinas Mora', 1, '1048765432', '2012-02-02', 36, '1992-04-18', 'M', '3134567890', 'mateo.salinas@example.com', 36, 36, 1);
INSERT INTO Persona (id_persona, nombre_completo, apellido_completo, fk_tipodocumento, numero_identificacion, fecha_expedicion, fk_ciudadexpedicion, fecha_nacimiento, sexo, telefono, correo_electronico, fk_ciudadnacimiento, fk_ciudadresidencia, fk_estado) VALUES
(81, 'Karen Julieth', 'Beltran Rueda', 1, '1083214567', '2009-07-09', 61, '1984-07-07', 'F', '3067890123', 'karen.beltran@example.com', 61, 61, 1);




-- insercion de madres sustitutas

INSERT INTO MadreSustituta (id_madresustituta, descripcion, fecha_inicio, fk_estado, fk_persona) VALUES 
    (1, 'Madre sustituta con experiencia en el cuidado de niños menores de 5 años.', '2023-01-10', 1, 1),
    (2, 'Experiencia en el cuidado de adolescentes y atención a situaciones de vulnerabilidad.', '2023-02-15',1, 2),
    (3, 'Atención especializada en cuidados especiales y primeros auxilios.', '2023-03-20', 1, 3),
    (4, 'Capacitación en psicología infantil y manejo de conductas agresivas.', '2023-04-10',1, 4),
    (5, 'Madre sustituta con enfoque en atención a niños con discapacidad.', '2023-05-05', 1, 5),
    (6, 'Certificada en primeros auxilios y capacitación en manejo de crisis.', '2023-06-15', 1, 6),
    (7, 'Experiencia en el cuidado de niños en situación de riesgo social.', '2023-07-22', 1, 7),
    (8, 'Apoyo a adolescentes con problemas de conducta y adaptación social.', '2023-08-01', 1, 8),
    (9, 'Madre sustituta con experiencia en atención a lactantes y neonatos.', '2023-09-10', 1, 9),
    (10, 'Capacitada en orientación vocacional para adolescentes en situación de riesgo.', '2023-10-18',1, 10);


-- insercion de las red de apoyo

INSERT INTO RedApoyo (id_redapoyo, fecha_inicio, fecha_final, fk_persona, fk_madresustituta, fk_estado) VALUES 
    (1, '2023-01-10', NULL, 11, 1, 1),
    (2, '2023-02-15', NULL, 12, 2, 1),
    (3, '2023-03-20', NULL, 13, 3, 1),
    (4, '2023-04-10', NULL, 14, 4, 1),
    (5, '2023-05-05', NULL, 15, 5, 1),
    (6, '2023-06-15', NULL, 16, 6, 1),
    (7, '2023-07-22', NULL, 17, 7, 1),
    (8, '2023-08-01', NULL, 18, 8, 1),
    (9, '2023-09-10', NULL, 19, 9, 1),
    (10, '2023-10-18', NULL,20, 10, 1);

-- insercion de 10 hogares para 10 madres
INSERT INTO Hogar (id_hogar, fecha_registro, fecha_final, fk_ciudad, barrio, direccion, estrato, num_habitaciones, descripcion, fk_estado, fk_madresustituta) VALUES
    (1, '2023-01-15', NULL, 42, 'El Vergel', 'Calle 123 #45-67', 3, 4, 'Hogar adecuado con espacios amplios y áreas recreativas', 1, 1),
    (2, '2023-02-20', NULL, 54, 'La Arboleda', 'Carrera 56 #12-34', 4, 3, 'Hogar familiar con jardín amplio y acceso a transporte público', 1, 2),
    (3, '2023-03-25', NULL, 36, 'Las Palmas', 'Avenida 45 #89-01', 2, 5, 'Vivienda con cocina amplia y parque cercano', 1, 3),
    (4, '2023-04-10', NULL, 16, 'Santa Clara', 'Calle 67 #89-01', 3, 3, 'Hogar tranquilo y seguro, con varias rutas de transporte', 1, 4),
    (5, '2023-05-10', NULL, 16, 'Villa Esperanza', 'Carrera 89 #34-56', 2, 2, 'Casa pequeña, ideal para una familia pequeña', 1, 5),
    (6, '2023-06-15', NULL, 65, 'Las Acacias', 'Avenida 56 #45-78', 3, 4, 'Hogar bien ubicado con buenos servicios cerca', 1, 6),
    (7, '2023-07-01', NULL, 21, 'El Triunfo', 'Calle 98 #12-34', 4, 3, 'Hogar moderno con gimnasio y parque cerca', 1, 7),
    (8, '2023-08-05', NULL, 48, 'El Sol', 'Carrera 23 #45-67', 2, 4, 'Vivienda con buena iluminación natural y parque infantil', 1, 8),
    (9, '2023-09-10', NULL, 40, 'El Progreso', 'Calle 12 #56-78', 3, 3, 'Casa tranquila con ambiente familiar, ubicada en zona residencial', 1, 9),
    (10, '2023-10-15', NULL, 43, 'La Esperanza', 'Avenida 12 #34-56', 4, 5, 'Hogar con espacios amplios, ideal para niños', 1, 10);

-- insercion de los 40 niños

INSERT INTO Ninio (
    id_ninio, descripcion, barrio, direccion, estrato, peso, estatura,
    fecha_registro, motivo, fk_estado, fk_persona
) VALUES
(1, 'Niño ingresado con signos de vulnerabilidad social.', 'Pueblo Nuevo', 'Calle 3D #4-90', 2, 55, 165, '2025-05-05', 'Retiro por protección del ICBF', 1, 21),
(2, 'Niño ingresado con signos de vulnerabilidad social.', 'La Candelaria', 'Carrera 5 #6-21', 2, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 22),
(3, 'Niño ingresado con signos de vulnerabilidad social.', 'San Cristóbal', 'Calle 10 #8-35', 2, 55, 162, '2025-05-05', 'Retiro por protección del ICBF', 1, 23),
(4, 'Niño ingresado con signos de vulnerabilidad social.', 'La Esmeralda', 'Carrera 9 #7-56', 2, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 24),
(5, 'Niño ingresado con signos de vulnerabilidad social.', 'La paz', 'Calle 12A #5-40', 3, 55, 165, '2025-05-05', 'Retiro por protección del ICBF', 1, 25),
(6, 'Niño ingresado con signos de vulnerabilidad social.', 'Nueva Esperanza', 'Carrera 22 #6-73', 3, 55, 165, '2025-05-05', 'Retiro por protección del ICBF', 1, 26),
(7, 'Niño ingresado con signos de vulnerabilidad social.', 'Engativá', 'Calle 14B #3-88', 2, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 27),
(8, 'Niño ingresado con signos de vulnerabilidad social.', 'Fontibón', 'Carrera 7 #5-34', 3, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 28),
(9, 'Niño ingresado con signos de vulnerabilidad social.', 'Usaquén', 'Calle 8C #4-60', 3, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 29),
(10, 'Niño ingresado con signos de vulnerabilidad social.', 'Tovar', 'Carrera 10 #7-20', 4, 45, 150, '2025-05-05', 'Retiro por protección del ICBF', 1, 30),
(11, 'Niño ingresado con signos de vulnerabilidad social.', 'Teusaquillo', 'Calle 6D #3-17', 3, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 31),
(12, 'Niño ingresado con signos de vulnerabilidad social.', 'Barrios Unidos', 'Carrera 8E #4-48', 3, 55, 160, '2025-05-05', 'Retiro por protección del ICBF', 1, 32),
(13, 'Niño ingresado con signos de vulnerabilidad social.', 'Santa Fe', 'Calle 9 #5-50', 2, 65, 170, '2025-05-05', 'Retiro por protección del ICBF', 1, 33),
(14, 'Niño ingresado con signos de vulnerabilidad social.', 'Antonio Nariño', 'Carrera 6 #8-61', 2, 62, 168, '2025-05-05', 'Retiro por protección del ICBF', 1, 34),
(15, 'Niño ingresado con signos de vulnerabilidad social.', 'Tunjuelito', 'Calle 11 #6-33', 2, 45, 150, '2025-05-05', 'Retiro por protección del ICBF', 1, 35),
(16, 'Niño ingresado con signos de vulnerabilidad social.', 'Los Mártires', 'Carrera 4 #7-18', 2, 45, 150, '2025-05-05', 'Retiro por protección del ICBF', 1, 36),
(17, 'Niño ingresado con signos de vulnerabilidad social.', 'Rafael Uribe Uribe', 'Calle 5B #9-40', 2, 55, 165, '2025-05-05', 'Retiro por protección del ICBF', 1, 37),
(18, 'Niño ingresado con signos de vulnerabilidad social.', 'Usme', 'Carrera 7A #6-75', 2, 55, 165, '2025-05-05', 'Retiro por protección del ICBF', 1, 38),
(19, 'Niño ingresado con signos de vulnerabilidad social.', 'San Francisco', 'Calle 13 #3-19', 2, 45, 150, '2025-05-05', 'Retiro por protección del ICBF', 1, 39),
(20, 'Niño ingresado con signos de vulnerabilidad social.', 'La Victoria', 'Carrera 2 #5-90', 1, 13, 90, '2025-05-05', 'Retiro por protección del ICBF', 1, 40);

INSERT INTO Ninio (
    id_ninio, descripcion, barrio, direccion, estrato, peso, estatura,
    fecha_registro, motivo, fk_estado, fk_persona
) VALUES
(21, 'Niña ingresada con signos de vulnerabilidad social.', 'Ciudad Bolívar', 'Calle 6A #3-21', 2, 52, 160, '2025-05-06', 'Retiro por protección del ICBF', 1, 41),
(22, 'Niña ingresada con signos de vulnerabilidad social.', 'Chapinero', 'Carrera 7B #8-90', 3, 52, 158, '2025-05-06', 'Retiro por protección del ICBF', 1, 42),
(23, 'Niña ingresada con signos de vulnerabilidad social.', 'Suba', 'Calle 12 #6-45', 2, 50, 155, '2025-05-06', 'Retiro por protección del ICBF', 1, 43),
(24, 'Niña ingresada con signos de vulnerabilidad social.', 'Kennedy', 'Carrera 8A #7-32', 3, 50, 155, '2025-05-06', 'Retiro por protección del ICBF', 1, 44),
(25, 'Niña ingresada con signos de vulnerabilidad social.', 'Usaquén', 'Calle 10B #5-81', 3, 50, 154, '2025-05-06', 'Retiro por protección del ICBF', 1, 45),
(26, 'Niña ingresada con signos de vulnerabilidad social.', 'Teusaquillo', 'Carrera 11 #6-70', 3, 49, 153, '2025-05-06', 'Retiro por protección del ICBF', 1, 46),
(27, 'Niña ingresada con signos de vulnerabilidad social.', 'Fontibón', 'Calle 8C #9-33', 2, 49, 152, '2025-05-06', 'Retiro por protección del ICBF', 1, 47),
(28, 'Niña ingresada con signos de vulnerabilidad social.', 'La Candelaria', 'Carrera 5A #4-90', 2, 47, 150, '2025-05-06', 'Retiro por protección del ICBF', 1, 48),
(29, 'Niña ingresada con signos de vulnerabilidad social.', 'San Cristóbal', 'Calle 9 #3-14', 2, 47, 150, '2025-05-06', 'Retiro por protección del ICBF', 1, 49),
(30, 'Niña ingresada con signos de vulnerabilidad social.', 'Bosa', 'Carrera 6 #7-60', 2, 46, 149, '2025-05-06', 'Retiro por protección del ICBF', 1, 50),
(31, 'Niña ingresada con signos de vulnerabilidad social.', 'Engativá', 'Calle 5D #6-40', 3, 45, 148, '2025-05-06', 'Retiro por protección del ICBF', 1, 51),
(32, 'Niña ingresada con signos de vulnerabilidad social.', 'Los Mártires', 'Carrera 10 #5-70', 2, 45, 147, '2025-05-06', 'Retiro por protección del ICBF', 1, 52),
(33, 'Niña ingresada con signos de vulnerabilidad social.', 'Santa Fe', 'Calle 7 #9-33', 2, 44, 146, '2025-05-06', 'Retiro por protección del ICBF', 1, 53),
(34, 'Niña ingresada con signos de vulnerabilidad social.', 'Barrios Unidos', 'Carrera 4B #6-55', 3, 43, 145, '2025-05-06', 'Retiro por protección del ICBF', 1, 54),
(35, 'Niña ingresada con signos de vulnerabilidad social.', 'Antonio Nariño', 'Calle 13A #5-20', 3, 42, 143, '2025-05-06', 'Retiro por protección del ICBF', 1, 55),
(36, 'Niña ingresada con signos de vulnerabilidad social.', 'Rafael Uribe Uribe', 'Carrera 2 #4-18', 2, 40, 140, '2025-05-06', 'Retiro por protección del ICBF', 1, 56),
(37, 'Niña ingresada con signos de vulnerabilidad social.', 'Tunjuelito', 'Calle 4 #2-98', 2, 38, 135, '2025-05-06', 'Retiro por protección del ICBF', 1, 57),
(38, 'Niña ingresada con signos de vulnerabilidad social.', 'Usme', 'Carrera 3C #5-73', 2, 35, 130, '2025-05-06', 'Retiro por protección del ICBF', 1, 58),
(39, 'Niña ingresada con signos de vulnerabilidad social.', 'La Victoria', 'Calle 6B #7-80', 2, 20, 105, '2025-05-06', 'Retiro por protección del ICBF', 1, 59),
(40, 'Niña ingresada con signos de vulnerabilidad social.', 'El Amparo', 'Carrera 1A #3-10', 1, 12, 88, '2025-05-06', 'Retiro por protección del ICBF', 1, 60);

INSERT INTO Ninio (
    id_ninio, descripcion, barrio, direccion, estrato, peso, estatura,
    fecha_registro, motivo, fk_estado, fk_persona
) VALUES
(41, 'Niña ingresada con signos de vulnerabilidad social.', 'Villa Hermosa', 'Calle 10C #6-29', 2, 43, 144, '2025-05-08', 'Retiro por protección del ICBF', 1, 61);

-- inserciones en la tabla vinculo. 

INSERT INTO Vinculo (
    id_vinculo, fk_madresustituta, fk_ninio, fecha_ingreso, fecha_salida,
    altura_final, peso_ingreso, peso_final, fk_estado
) VALUES
(1, 1, 1, '2025-05-08', NULL, NULL, 55, NULL, 1),
(2, 1, 2, '2025-05-08', NULL, NULL, 57, NULL, 1),
(3, 1, 3, '2025-05-08', NULL, NULL, 54, NULL, 1),
(4, 1, 4, '2025-05-08', NULL, NULL, 56, NULL, 1),

(5, 2, 5, '2025-05-08', NULL, NULL, 58, NULL, 1),
(6, 2, 6, '2025-05-08', NULL, NULL, 59, NULL, 1),
(7, 2, 7, '2025-05-08', NULL, NULL, 53, NULL, 1),
(8, 2, 8, '2025-05-08', NULL, NULL, 52, NULL, 1),

(9, 3, 9, '2025-05-08', NULL, NULL, 51, NULL, 1),
(10, 3, 10, '2025-05-08', NULL, NULL, 43, NULL, 1),
(11, 3, 11, '2025-05-08', NULL, NULL, 50, NULL, 1),
(12, 3, 12, '2025-05-08', NULL, NULL, 48, NULL, 1),

(13, 4, 13, '2025-05-08', NULL, NULL, 60, NULL, 1),
(14, 4, 14, '2025-05-08', NULL, NULL, 58, NULL, 1),
(15, 4, 15, '2025-05-08', NULL, NULL, 40, NULL, 1),
(16, 4, 16, '2025-05-08', NULL, NULL, 41, NULL, 1),

(17, 5, 17, '2025-05-08', NULL, NULL, 57, NULL, 1),
(18, 5, 18, '2025-05-08', NULL, NULL, 58, NULL, 1),
(19, 5, 19, '2025-05-08', NULL, NULL, 49, NULL, 1),
(20, 5, 20, '2025-05-08', NULL, NULL, 12, NULL, 1),

(21, 6, 21, '2025-05-08', NULL, NULL, 52, NULL, 1),
(22, 6, 22, '2025-05-08', NULL, NULL, 52, NULL, 1),
(23, 6, 23, '2025-05-08', NULL, NULL, 50, NULL, 1),
(24, 6, 24, '2025-05-08', NULL, NULL, 50, NULL, 1),

(25, 7, 25, '2025-05-08', NULL, NULL, 50, NULL, 1),
(26, 7, 26, '2025-05-08', NULL, NULL, 49, NULL, 1),
(27, 7, 27, '2025-05-08', NULL, NULL, 49, NULL, 1),
(28, 7, 28, '2025-05-08', NULL, NULL, 47, NULL, 1),

(29, 8, 29, '2025-05-08', NULL, NULL, 47, NULL, 1),
(30, 8, 30, '2025-05-08', NULL, NULL, 46, NULL, 1),
(31, 8, 31, '2025-05-08', NULL, NULL, 45, NULL, 1),
(32, 8, 32, '2025-05-08', NULL, NULL, 45, NULL, 1),

(33, 9, 33, '2025-05-08', NULL, NULL, 44, NULL, 1),
(34, 9, 34, '2025-05-08', NULL, NULL, 43, NULL, 1),
(35, 9, 35, '2025-05-08', NULL, NULL, 42, NULL, 1),
(36, 9, 36, '2025-05-08', NULL, NULL, 40, NULL, 1),

(37, 10, 37, '2025-05-08', NULL, NULL, 38, NULL, 1),
(38, 10, 38, '2025-05-08', NULL, NULL, 35, NULL, 1),
(39, 10, 39, '2025-05-08', NULL, NULL, 20, NULL, 1),
(40, 10, 40, '2025-05-08', NULL, NULL, 12, NULL, 1),
(41, 10, 41, '2025-05-08', NULL, NULL, 43, NULL, 1);

-- insercion de 20 parentesco

INSERT INTO Parentesco (id_parentesco, fk_tipoparentesco, observaciones, fk_persona, fk_estado) VALUES
(1, 3, 'Abuelo comprometido con el cuidado del menor.', 62, 1),
(2, 1, 'Padre biológica registrada en el sistema.', 63, 1),
(3, 2, 'Madre mayor con custodia provisional.', 64, 1),
(4, 4, 'Abuela materna encargada temporalmente.', 65, 1),
(5, 5, 'Tio paterno con rol activo en la crianza.', 66, 1),
(6, 6, 'Tia cercana que actúa como acudiente.', 67, 1),
(7, 1, 'Padre con antecedentes de protección del ICBF.', 68, 1),
(8, 2, 'Madre autorizada por defensoría de familia.', 69, 1),
(9, 3, 'Abuelo con visitas supervisadas por el ICBF.', 70, 1),
(10, 5, 'Tio con antecedentes como cuidadora.', 71, 1),
(11, 4, 'Abuela con solicitud de adopción.', 72, 1),
(12, 1, 'Padre gestante con seguimiento de bienestar.', 73, 1),
(13, 6, 'Abuela de la familia que brinda apoyo.', 74, 1),
(14, 2, 'Madre en custodia compartida.', 75, 1),
(15, 5, 'Tio responsable de alimentación y salud.', 76, 1),
(16, 4, 'Abuela con medidas de protección vigentes.', 77, 1),
(17, 3, 'Abuelo biológico con régimen de visitas.', 78, 1),
(18, 2, 'Madre responsable de transporte escolar.', 79, 1),
(19, 1, 'Padre con intervención psicosocial previa.', 80, 1),
(20, 6, 'Tio autorizado como acudiente temporal.', 81, 1);

-- insercion de relacion familiar

INSERT INTO RelacionFamiliar (
    fk_ninio, fk_parentesco, convivencia, padre_biologico, tutor_legal, fk_estado
) VALUES
(1, 1, true, false, true, 1),
(2, 1, false, false, true, 1),
(3, 2, true, true, true, 1),
(4, 2, false, true, true, 1),
(5, 3, true, true, true, 1),
(6, 3, false, true, true, 1),
(7, 4, true, false, true, 1),
(8, 4, false, false, true, 1),
(9, 5, true, false, true, 1),
(10, 5, false, false, true, 1),
(11, 6, true, false, true, 1),
(12, 6, false, false, true, 1),
(13, 7, true, true, true, 1),
(14, 7, false, true, true, 1),
(15, 8, true, true, true, 1),
(16, 8, false, true, true, 1),
(17, 9, true, false, true, 1),
(18, 9, false, false, true, 1),
(19, 10, true, false, true, 1),
(20, 10, false, false, true, 1),
(21, 11, true, false, true, 1),
(22, 11, false, false, true, 1),
(23, 12, true, true, true, 1),
(24, 12, false, true, true, 1),
(25, 13, true, false, true, 1),
(26, 13, false, false, true, 1),
(27, 14, true, true, true, 1),
(28, 14, false, true, true, 1),
(29, 15, true, false, true, 1),
(30, 15, false, false, true, 1),
(31, 16, true, false, true, 1),
(32, 16, false, false, true, 1),
(33, 17, true, false, true, 1),
(34, 17, false, false, true, 1),
(35, 18, true, true, true, 1),
(36, 18, false, true, true, 1),
(37, 19, true, true, true, 1),
(38, 19, false, true, true, 1),
(39, 20, true, false, true, 1),
(40, 20, false, false, true, 1);

insert into relacionfamiliar values(41,20,false,false,true,1);


-- crear procedimientos para encapsular informacion en insercion

-- procedimiento para usuario

CREATE OR REPLACE PROCEDURE insertar_usuario(
    IN p_contrasenia TEXT,
    IN p_fk_persona INTEGER,
    IN p_fk_estado SMALLINT
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_usuario INTEGER;
BEGIN
    select max(id_usuario)+1 into pk_usuario from usuario;
    if pk_usuario is null then
	pk_usuario:=1;
    end if;
   
    INSERT INTO Usuario(id_usuario,contrasenia,fk_persona,fk_estado)
    VALUES (
        pk_usuario,p_contrasenia,p_fk_persona,p_fk_estado
    );
END;
$$;


-- procedimiento para persona

CREATE OR REPLACE PROCEDURE insertar_persona(
    IN p_nombre_completo VARCHAR,
    IN p_apellido_completo VARCHAR,
    IN p_fk_tipodocumento SMALLINT,
    IN p_numero_identificacion VARCHAR,
    IN p_fecha_expedicion DATE,
    IN p_fk_ciudadexpedicion SMALLINT,
    IN p_fecha_nacimiento DATE,
    IN p_sexo CHAR,
    IN p_telefono VARCHAR,
    IN p_correo_electronico VARCHAR,
    IN p_fk_ciudadnacimiento SMALLINT,
    IN p_fk_ciudadresidencia SMALLINT,
    IN p_fk_estado SMALLINT
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_persona INTEGER;
BEGIN

    select max(id_persona)+1 into pk_persona from persona;
    if pk_persona is null then
	pk_persona:=1;
    end if;

    INSERT INTO Persona (id_persona,nombre_completo,apellido_completo,fk_tipodocumento,numero_identificacion,fecha_expedicion,fk_ciudadexpedicion,fecha_nacimiento,sexo,telefono,correo_electronico,fk_ciudadnacimiento,fk_ciudadresidencia,fk_estado)
    VALUES (
        pk_persona,p_nombre_completo,p_apellido_completo,p_fk_tipodocumento,p_numero_identificacion,
	p_fecha_expedicion,p_fk_ciudadexpedicion,p_fecha_nacimiento,p_sexo,p_telefono,
	p_correo_electronico,p_fk_ciudadnacimiento,p_fk_ciudadresidencia,p_fk_estado
    );
END;
$$;


-- procedimiento para madre sustituta

CREATE OR REPLACE PROCEDURE insertar_madresustituta(
    p_descripcion TEXT,
    p_fecha_inicio DATE,
    p_fk_persona INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_madresustituta INTEGER;
BEGIN
    select max(id_madresustituta)+1 into pk_madresustituta from madresustituta;
    if pk_madresustituta is null then
	pk_madresustituta:=1;
    end if;
    INSERT INTO MadreSustituta (id_madresustituta,descripcion,fecha_inicio,fk_persona ) 
    VALUES (pk_madresustituta,p_descripcion,p_fecha_inicio,p_fk_persona);
END;
$$;

--procedimiento red apoyo

CREATE OR REPLACE PROCEDURE insertar_redapoyo(
    p_fecha_inicio DATE,
    p_fk_persona INTEGER,
    p_fk_madresustituta INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE 
pk_redapoyo INTEGER;
cantidad_red SMALLINT;
BEGIN 

    select count(id_redapoyo) into cantidad_red from redapoyo where fk_madresustituta=p_fk_madresustituta and fk_estado=1;
    if cantidad_red>=1 then
	RAISE EXCEPTION 'La madre con ID % ya tiene una red de apoyo activa', p_fk_madresustituta;
	return;
    end if;

    select max(id_redapoyo)+1 into pk_redapoyo from redapoyo;
    if pk_redapoyo is null then
	pk_redapoyo:=1;
    end if;
    INSERT INTO RedApoyo (id_redapoyo,fecha_inicio,fk_persona,fk_madresustituta)
    VALUES (pk_redapoyo,p_fecha_inicio,p_fk_persona,p_fk_madresustituta);
END;
$$;

-- procedimiento hogar

CREATE OR REPLACE PROCEDURE insertar_hogar(
    p_fecha_registro DATE,
    p_fk_ciudad SMALLINT,
    p_barrio VARCHAR(30),
    p_direccion VARCHAR(30),
    p_estrato SMALLINT,
    p_num_habitaciones SMALLINT,
    p_descripcion TEXT,
    p_fk_madresustituta INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_hogar INTEGER;
cantidad_hogar SMALLINT;
BEGIN
    
    select count(id_hogar) into cantidad_hogar from hogar where fk_madresustituta=p_fk_madresustituta and fk_estado=1;
    if cantidad_hogar>=1 then
	RAISE EXCEPTION 'La madre con ID % ya tiene un hogar asignado activo', p_fk_madresustituta;
	return;
    end if;
 	
    select max(id_hogar)+1 into pk_hogar from hogar;
    if pk_hogar is null then
	pk_hogar:=1;
    end if;
    INSERT INTO Hogar (id_hogar,fecha_registro,fk_ciudad,barrio,direccion,estrato,num_habitaciones,descripcion,fk_madresustituta)
	VALUES (pk_hogar,p_fecha_registro,p_fk_ciudad,p_barrio,p_direccion,p_estrato,p_num_habitaciones,p_descripcion,p_fk_madresustituta
    	);
END;
$$;

-- procedimiento para ninio

CREATE OR REPLACE PROCEDURE insertar_ninio(
    p_descripcion TEXT,
    p_barrio VARCHAR,
    p_direccion TEXT,
    p_estrato SMALLINT,
    p_peso DECIMAL,
    p_estatura DECIMAL,
    p_fecha_registro DATE,
    p_motivo TEXT,
    p_fk_persona INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_ninio INTEGER;
BEGIN
    select max(id_ninio)+1 into pk_ninio from ninio;
    if pk_ninio is null then
	pk_ninio:=1;
    end if;
    INSERT INTO Ninio (
        id_ninio,descripcion,barrio,direccion,estrato,peso,estatura,fecha_registro,motivo,fk_persona
    ) VALUES (
        pk_ninio,p_descripcion,p_barrio,p_direccion,p_estrato,p_peso,p_estatura,p_fecha_registro,p_motivo,p_fk_persona
    );
END;
$$;

-- procedimiento para relacion familiar

CREATE OR REPLACE PROCEDURE insertar_relacionfamiliar(
    p_fk_ninio INTEGER,
    p_fk_parentesco INTEGER,
    p_convivencia BOOLEAN,
    p_padre_biologico BOOLEAN,
    p_tutor_legal BOOLEAN,
    p_fk_estado SMALLINT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO RelacionFamiliar (fk_ninio,fk_parentesco,convivencia,padre_biologico,tutor_legal,fk_estado
    ) VALUES (
        p_fk_ninio,p_fk_parentesco,p_convivencia,p_padre_biologico,p_tutor_legal,p_fk_estado
    );
END;
$$;

-- procedimiento para parentesco

CREATE OR REPLACE PROCEDURE insertar_parentesco(
    p_fk_tipoparentesco SMALLINT,
    p_observaciones TEXT,
    p_fk_persona INTEGER,
    p_fk_estado SMALLINT
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_parentesco INTEGER;
BEGIN
    select max(id_parentesco)+1 into pk_parentesco from parentesco;
    if pk_parentesco is null then
	pk_parentesco:=1;
    end if;
    INSERT INTO Parentesco (
        id_parentesco,
        fk_tipoparentesco,
        observaciones,
        fk_persona,
        fk_estado
    ) VALUES (
	pk_parentesco,
        p_fk_tipoparentesco,
        p_observaciones,
        p_fk_persona,
        p_fk_estado
    );
END;
$$;

-- procedimiento para la tabla vinculo
CREATE OR REPLACE PROCEDURE insertar_vinculo(
    p_fk_madresustituta INTEGER,
    p_fk_ninio INTEGER,
    p_fecha_ingreso DATE,
    p_peso_ingreso DECIMAL
)
LANGUAGE plpgsql
AS $$
DECLARE
pk_vinculo INTEGER;
BEGIN
     select max(id_vinculo)+1 into pk_vinculo from vinculo;
    if pk_vinculo is null then
	pk_vinculo:=1;
    end if;
    INSERT INTO Vinculo (
        id_vinculo,
        fk_madresustituta,
        fk_ninio,
        fecha_ingreso,
        peso_ingreso
    ) VALUES (
        pk_vinculo,
        p_fk_madresustituta,
        p_fk_ninio,
        p_fecha_ingreso,
        p_peso_ingreso
    );
END;
$$;


-- creacion de 4 sequencias para las tablas comportamiento, medicamento, citasmedicas y actividades

-- Secuencia para actividad
CREATE SEQUENCE Sequencia_actividad
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

-- Secuencia para comportamiento
CREATE SEQUENCE Sequencia_comportamiento
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

-- Secuencia para medicamento
CREATE SEQUENCE Sequencia_medicamento
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

-- Secuencia para cita médica
CREATE SEQUENCE Sequencia_citamedica
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- procedimientos para las 4 tablas faltantes con sus 4 sequencias respectivas

-- comportamiento
CREATE OR REPLACE PROCEDURE insertar_comportamiento(
    IN p_fecha_registro DATE,
    IN p_descripcion TEXT,
    IN p_observaciones TEXT,
    IN p_fk_ninio INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Comportamiento (
        id_comportamiento, fecha_registro, descripcion, observaciones, fk_ninio
    ) VALUES (
        nextval('Sequencia_comportamiento'),
        p_fecha_registro,
        p_descripcion,
        p_observaciones,
        p_fk_ninio
    );
END;
$$;

-- cita medica
CREATE OR REPLACE PROCEDURE insertar_citamedica(
    IN p_fecha_cita DATE,
    IN p_nombre_doctor VARCHAR,
    IN p_descripcion TEXT,
    IN p_observaciones TEXT,
    IN p_asitio BOOLEAN,
    IN p_fk_ninio INTEGER,
    IN p_fk_especialidad SMALLINT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO CitasMedicas (
        id_citamedica, fecha_cita, nombre_doctor, descripcion, observaciones, 
        asitio, fk_ninio, fk_especialidad
    ) VALUES (
        nextval('Sequencia_citamedica'),
        p_fecha_cita,
        p_nombre_doctor,
        p_descripcion,
        p_observaciones,
        p_asitio,
        p_fk_ninio,
        p_fk_especialidad
    );
END;
$$;

-- medicamento

CREATE OR REPLACE PROCEDURE insertar_medicamento(
    IN p_nombre VARCHAR,
    IN p_descripcion TEXT,
    IN p_dosificacion INTEGER,
    IN p_frecuencia INTEGER,
    IN p_fecha_inicio DATE,
    IN p_fecha_final DATE,
    IN p_observaciones TEXT,
    IN p_fk_ninio INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Medicamentos (
        id_medicamento, nombre, descripcion, dosificacion, frecuencia, 
        fecha_inicio, fecha_final, observaciones,fk_ninio
    ) VALUES (
        nextval('Sequencia_medicamento'),
        p_nombre,
        p_descripcion,
        p_dosificacion,
        p_frecuencia,
        p_fecha_inicio,
        p_fecha_final,
        p_observaciones,
        p_fk_ninio
    );
END;
$$;


-- actividad 

CREATE OR REPLACE PROCEDURE insertar_actividad(
    IN p_fk_actividadrealizada SMALLINT,
    IN p_fecha_inicio DATE,
    IN p_nombre_encargado VARCHAR,
    IN p_descripcion TEXT,
    IN p_observaciones TEXT,
    IN p_fk_ninio INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Actividades (
        id_actividad, fk_actividadrealizada, fecha_inicio,
        nombre_encargado, descripcion, observaciones,fk_ninio
    ) VALUES (
        nextval('Sequencia_actividad'),
        p_fk_actividadrealizada,
        p_fecha_inicio,
        p_nombre_encargado,
        p_descripcion,
        p_observaciones,
        p_fk_ninio
    );
END;
$$;



-- creacion de indices

CREATE UNIQUE INDEX idx_numeroidentificacion
ON persona (numero_identificacion);



-- creacion de triggers

-- trigger de insercion para tabla citasmedicas para poner un estado de forma automatica dependiendo de la fecha de la cita.

create or replace function funcionestado_insercion()
returns trigger as $$
declare
fk_estado smallint;
begin

if new.fecha_cita>=current_date then
new.fk_estado=1;
else
new.fk_estado=5;
end if;
return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_insercion
BEFORE INSERT OR UPDATE ON citasmedicas
FOR EACH ROW
EXECUTE FUNCTION funcionestado_insercion();

-- trigger de insercion y actualizacion para la tabla actividades, cambiar el estado dependiendo de la fecha final

create or replace function funcionestado_insercionactividades()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if tg_op='INSERT' then
	new.fk_estado:=1;
elsif tg_op='UPDATE' then
	if NEW.fecha_final IS NOT NULL then
		new.fk_estado:=5;
	end if;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_insercionactividades
BEFORE INSERT OR UPDATE ON actividades
FOR EACH ROW
EXECUTE FUNCTION funcionestado_insercionactividades();

-- trigger de insercion o actualizacion para la tabla medicamentos, cambiar el estado dependiendo de la fecha final.
create or replace function funcionestado_insercionmedicamentos()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_final is not null and new.fecha_final>current_date then
	new.fk_estado:=1;
else
	new.fk_estado:=5;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_medicamentos
BEFORE INSERT OR UPDATE ON medicamentos
FOR EACH ROW
EXECUTE FUNCTION funcionestado_insercionmedicamentos();


-- trigger que cambiara el estado dependiendo de la fecha final para las tablas de madre, red de apoyo, ninio y vinculo

-- trigger para madre sustituta 
create or replace function funcionestado_madre()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_final is not null then
	new.fk_estado:=5;
else
	new.fk_estado:=1;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_madre
BEFORE INSERT OR UPDATE ON madresustituta
FOR EACH ROW
EXECUTE FUNCTION funcionestado_madre();

-- trigger para red de apoyo 
create or replace function funcionestado_redapoyo()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_final is not null then
	new.fk_estado:=5;
else
	new.fk_estado:=1;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_redapoyo
BEFORE INSERT OR UPDATE ON redapoyo
FOR EACH ROW
EXECUTE FUNCTION funcionestado_redapoyo();

-- trigger para ninio 
create or replace function funcionestado_ninio()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_salida is not null then
	new.fk_estado:=5;
else
	new.fk_estado:=1;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_ninio
BEFORE INSERT OR UPDATE ON ninio
FOR EACH ROW
EXECUTE FUNCTION funcionestado_ninio();

-- trigger para vinculo
create or replace function funcionestado_vinculo()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_salida is not null then
	new.fk_estado:=5;
else
	new.fk_estado:=1;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_vinculo
BEFORE INSERT OR UPDATE ON vinculo
FOR EACH ROW
EXECUTE FUNCTION funcionestado_vinculo();

-- trigger para hogar 
create or replace function funcionestado_hogar()
returns trigger as $$
declare
fk_estado INTEGER;
begin
if new.fecha_final is not null then
	new.fk_estado:=5;
else
	new.fk_estado:=1;

end if;

return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggerestado_hogar
BEFORE INSERT OR UPDATE ON hogar
FOR EACH ROW
EXECUTE FUNCTION funcionestado_hogar();




-- trigger que actualice el peso del niño y la altura dependiendo del peso final y altura final del niño en la tabla vinculo


create or replace function funcion_actualizarninio()
returns trigger as $$
declare

begin
if new.peso_final is not null then
update ninio set peso=new.peso_final where id_ninio=new.fk_ninio;
end if;
if new.altura_final is not null then
update ninio set estatura=new.altura_final where id_ninio=new.fk_ninio;
end if;
return new;
end;
$$ language plpgsql;

CREATE TRIGGER triggeractualizar_ninio
AFTER UPDATE ON vinculo
FOR EACH ROW
EXECUTE FUNCTION funcion_actualizarninio();


-- creacion de funciones

-- funcion que retorna el estado de la cita dependiendo de la fecha.

CREATE OR REPLACE FUNCTION calcular_estado(fecha_cita DATE)
RETURNS SMALLINT AS $$
DECLARE
    fk_estado SMALLINT;
BEGIN
    IF fecha_cita > CURRENT_DATE THEN
        SELECT id_tipoestado INTO fk_estado FROM tipoestado WHERE nombre_estado = 'Pendiente';
    ELSIF fecha_cita < CURRENT_DATE THEN
        SELECT id_tipoestado INTO fk_estado FROM tipoestado WHERE nombre_estado = 'Finalizado';
    ELSE
        SELECT id_tipoestado INTO fk_estado FROM tipoestado WHERE nombre_estado = 'Activo';
    END IF;

    RETURN fk_estado;
END;
$$ LANGUAGE plpgsql;

-- funcion que retorna el numero de dias faltante para la cita o en caso contrario 0

CREATE OR REPLACE FUNCTION calcular_dias(fecha_inicio DATE, fecha_final DATE)
RETURNS SMALLINT AS $$
DECLARE
    dias_faltante SMALLINT;
BEGIN
    IF fecha_final is not null and fecha_final > fecha_inicio THEN
        SELECT (fecha_final-fecha_inicio) INTO dias_faltante;
    ELSE
        dias_faltante:=0;
    END IF;

    RETURN dias_faltante;
END;
$$ LANGUAGE plpgsql;

-- funcion que calcula el IMC y luego muestre en que categoria esta el ninio

CREATE OR REPLACE FUNCTION funcion_calcularIMC(peso DECIMAL(5,2), estatura DECIMAL(5,2))
RETURNS VARCHAR(60) AS $$
DECLARE 
    imc DECIMAL(10,2);
    categoria VARCHAR(60);
BEGIN
    estatura := (estatura / 100); 
    imc := (peso / (estatura * estatura));

    categoria := CASE
        WHEN imc < 16 THEN 'Bajo peso (delgadez severa)'
        WHEN imc BETWEEN 16 AND 16.9 THEN 'Bajo peso (delgadez moderada)'
        WHEN imc BETWEEN 17 AND 18.4 THEN 'Bajo peso (delgadez leve)'
        WHEN imc BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN imc BETWEEN 25 AND 29.9 THEN 'Sobrepeso'
        WHEN imc BETWEEN 30 AND 34.9 THEN 'Obesidad grado I'
        WHEN imc BETWEEN 35 AND 39.9 THEN 'Obesidad grado II'
        ELSE 'Obesidad grado III (mórbida)'
    END;

    RETURN categoria;
END;
$$ LANGUAGE plpgsql;

-- funcion que calcule la edad 
CREATE OR REPLACE FUNCTION calcular_edad(fecha_nacimiento DATE)
RETURNS INTEGER AS $$
DECLARE
    edad INTEGER;
BEGIN
    edad := DATE_PART('year', AGE(CURRENT_DATE, fecha_nacimiento));
    RETURN edad;
END;
$$ LANGUAGE plpgsql;

-- genera una funcion que calcula tiempo de experiencia

create or replace function calcular_experiencia(fecha_final DATE, fecha_inicio DATE)
returns VARCHAR(60) as $$
declare
anios smallint;
meses smallint;
dias smallint;
experiencia VARCHAR(60);
begin
if fecha_final is null then
fecha_final:=current_date;
end if;

SELECT EXTRACT(YEAR FROM AGE(fecha_final, fecha_inicio)) into anios;
SELECT EXTRACT(MONTH FROM AGE(fecha_final, fecha_inicio)) into meses;
SELECT EXTRACT(DAY FROM AGE(fecha_final, fecha_inicio)) into dias;

select concat(anios,' Anios, ',meses,' Meses y ',dias,' dias') into experiencia;
return experiencia;
end;

$$ language plpgsql;


-- funcion para clasificar diferencia de peso de un ninio (para la tabla vinculo)
CREATE OR REPLACE FUNCTION clasificar_cambio_peso(peso_inicial DECIMAL(5,2), peso_final DECIMAL(5,2))
RETURNS VARCHAR(50) AS $$
DECLARE
    diferencia DECIMAL(5,2);
    resultado VARCHAR(50);
BEGIN
    if peso_final is not null then
    	diferencia := peso_final - peso_inicial;

    	resultado := CASE
        	WHEN diferencia <= -5 THEN 'Pérdida significativa de peso'
        	WHEN diferencia between -4 and -1 THEN 'Pérdida leve de peso'
        	WHEN diferencia = 0 THEN 'Sin cambio'
        	WHEN diferencia between 1 and 5 THEN 'Aumento leve de peso'
        	ELSE 'Aumento significativo de peso'
    	END;
    else
     resultado:='N/A';
    end if;
    RETURN resultado;
END;
$$ LANGUAGE plpgsql;


insert into persona values(0,'Santiago','Cuellar Gonzalez',1,'1117495478','2005-07-07',55,'2005-07-07','M','3105863364','lolsanti05@gmail.com',55,55,1);

 



-- creacion de tablas y triggers de auditoria.

CREATE SCHEMA auditoria;

-- creacion de tabla auditoria para usuario (insercion, actualizacion y eliminacion);

CREATE TABLE auditoria.usuario_auditoria(
    id_auditoria INTEGER PRIMARY KEY,
    id_usuario INTEGER,
    contrasenia TEXT not null,
    fk_persona INTEGER,
    fk_estado SMALLINT,
    tipo_operacion VARCHAR(35),
    usuario VARCHAR(60),
    fecha_momento TIMESTAMPTZ,
    fk_valorviejo INTEGER
);

-- insercion 

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriausuario()
returns trigger as $$

declare 
pk_auditoria INTEGER;

begin
SELECT COALESCE(MAX(id_auditoria) + 1, 1) into pk_auditoria from auditoria.usuario_auditoria;

insert into auditoria.usuario_auditoria
values(pk_auditoria,new.id_usuario,new.contrasenia,new.fk_persona,new.fk_estado,TG_OP,current_user,now(),null);

RETURN NEW;

end;
$$ language plpgsql;

CREATE TRIGGER triggerinsertar_auditoriausuario
AFTER INSERT ON usuario
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriausuario();

-- update

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriausuario()
returns trigger as $$

declare 
pknueva_auditoria INTEGER;
pkvieja_auditoria INTEGER;


begin
SELECT COALESCE(MAX(auditoria.usuario_auditoria.id_auditoria) + 1, 1) into pkvieja_auditoria from auditoria.usuario_auditoria;
    
insert into auditoria.usuario_auditoria
values(pkvieja_auditoria,old.id_usuario,old.contrasenia,old.fk_persona,old.fk_estado,TG_OP,current_user,now(),null);


select max(auditoria.usuario_auditoria.id_auditoria)+1 into pknueva_auditoria from auditoria.usuario_auditoria;

insert into auditoria.usuario_auditoria
values(pknueva_auditoria,new.id_usuario,new.contrasenia,new.fk_persona,new.fk_estado,TG_OP,current_user,now(),pkvieja_auditoria);


RETURN NEW;

end;
$$ language plpgsql;

CREATE TRIGGER triggeractualizar_auditoriausuario
AFTER UPDATE ON usuario
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriausuario();


-- delete

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriausuario()
returns trigger as $$

declare 
pk_auditoria INTEGER;

begin

SELECT COALESCE(MAX(auditoria.usuario_auditoria.id_auditoria) + 1, 1) into pk_auditoria from auditoria.usuario_auditoria;

insert into auditoria.usuario_auditoria
values(pk_auditoria,old.id_usuario,old.contrasenia,old.fk_persona,old.fk_estado,TG_OP,current_user,now(),null);

RETURN OLD;

end;
$$ language plpgsql;

CREATE TRIGGER triggereliminar_auditoriausuario
AFTER DELETE ON usuario
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriausuario();


-- creacion de auditoria para tabla persona

CREATE TABLE auditoria.persona_auditoria (
    id_persona INTEGER,
    nombre_completo VARCHAR(25) NOT NULL,
    apellido_completo VARCHAR(25) NOT NULL,
    fk_tipodocumento SMALLINT NOT NULL,
    numero_identificacion VARCHAR(12) NOT NULL,
    fecha_expedicion DATE,
    fk_ciudadexpedicion SMALLINT,
    fecha_nacimiento DATE NOT NULL,
    sexo CHAR(1) NOT NULL,
    telefono VARCHAR(11),
    correo_electronico VARCHAR(45),
    fk_ciudadnacimiento SMALLINT NOT NULL,
    fk_ciudadresidencia SMALLINT NOT NULL,
    fk_estado SMALLINT NOT NULL,
    id_auditoria INTEGER PRIMARY KEY,         
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER                     
);


-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriapersona()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.persona_auditoria;

    INSERT INTO auditoria.persona_auditoria
    VALUES (
        new.id_persona,
        new.nombre_completo,
        new.apellido_completo,
        new.fk_tipodocumento,
        new.numero_identificacion,
        new.fecha_expedicion,
        new.fk_ciudadexpedicion,
        new.fecha_nacimiento,
        new.sexo,
        new.telefono,
        new.correo_electronico,
        new.fk_ciudadnacimiento,
        new.fk_ciudadresidencia,
        new.fk_estado,
        pk_auditoria,
        TG_OP,
        current_user,
        now(),
        null
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER triggerinsertar_auditoriapersona
AFTER INSERT ON persona
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriapersona();


-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriapersona()
RETURNS trigger AS $$

DECLARE 
    pk_nueva_auditoria INTEGER;
    pk_vieja_auditoria INTEGER;

BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_vieja_auditoria
    FROM auditoria.persona_auditoria;

    INSERT INTO auditoria.persona_auditoria
    VALUES (
        old.id_persona,
        old.nombre_completo,
        old.apellido_completo,
        old.fk_tipodocumento,
        old.numero_identificacion,
        old.fecha_expedicion,
        old.fk_ciudadexpedicion,
        old.fecha_nacimiento,
        old.sexo,
        old.telefono,
        old.correo_electronico,
        old.fk_ciudadnacimiento,
        old.fk_ciudadresidencia,
        old.fk_estado,
        pk_vieja_auditoria,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    
    SELECT pk_vieja_auditoria + 1
    INTO pk_nueva_auditoria;

    INSERT INTO auditoria.persona_auditoria
    VALUES (
        new.id_persona,
        new.nombre_completo,
        new.apellido_completo,
        new.fk_tipodocumento,
        new.numero_identificacion,
        new.fecha_expedicion,
        new.fk_ciudadexpedicion,
        new.fecha_nacimiento,
        new.sexo,
        new.telefono,
        new.correo_electronico,
        new.fk_ciudadnacimiento,
        new.fk_ciudadresidencia,
        new.fk_estado,
        pk_nueva_auditoria,
        TG_OP,
        current_user,
        now(),
        pk_vieja_auditoria
    );

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriapersona
AFTER UPDATE ON persona
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriapersona();


-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriapersona()
RETURNS trigger AS $$

DECLARE 
    pk_auditoria INTEGER;

BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.persona_auditoria;

    INSERT INTO auditoria.persona_auditoria
    VALUES (
        old.id_persona,
        old.nombre_completo,
        old.apellido_completo,
        old.fk_tipodocumento,
        old.numero_identificacion,
        old.fecha_expedicion,
        old.fk_ciudadexpedicion,
        old.fecha_nacimiento,
        old.sexo,
        old.telefono,
        old.correo_electronico,
        old.fk_ciudadnacimiento,
        old.fk_ciudadresidencia,
        old.fk_estado,
        pk_auditoria,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriapersona
AFTER DELETE ON persona
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriapersona();

insert into persona values(100,'santiago','cuellar',1,'11111','2025-02-02',1,'2025-02-02','M','312312312','satnia@cuelalr',1,1,1);


-- creacion de la auditoria madresustituta

CREATE TABLE auditoria.MadreSustituta_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_madresustituta INTEGER,
    descripcion TEXT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    fk_estado SMALLINT NOT NULL,
    fk_persona INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER  
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriamadresustituta()
RETURNS trigger AS $$

DECLARE
    pk_auditoria INTEGER;

BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.MadreSustituta_auditoria;

    INSERT INTO auditoria.MadreSustituta_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_madresustituta,
        NEW.descripcion,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.fk_estado,
        NEW.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriamadresustituta
AFTER INSERT ON MadreSustituta
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriamadresustituta();

-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriamadresustituta()
RETURNS trigger AS $$

DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;

BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.MadreSustituta_auditoria;

    -- Registro viejo
    INSERT INTO auditoria.MadreSustituta_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_madresustituta,
        OLD.descripcion,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.fk_estado,
        OLD.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.MadreSustituta_auditoria;

    INSERT INTO auditoria.MadreSustituta_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_madresustituta,
        NEW.descripcion,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.fk_estado,
        NEW.fk_persona,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriamadresustituta
AFTER UPDATE ON MadreSustituta
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriamadresustituta();


-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriamadresustituta()
RETURNS trigger AS $$

DECLARE
    pk_auditoria INTEGER;

BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.MadreSustituta_auditoria;

    INSERT INTO auditoria.MadreSustituta_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_madresustituta,
        OLD.descripcion,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.fk_estado,
        OLD.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriamadresustituta
AFTER DELETE ON MadreSustituta
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriamadresustituta();



-- creacin de la auditoria para red apoyo

CREATE TABLE auditoria.RedApoyo_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_redapoyo INTEGER,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    fk_persona INTEGER NOT NULL,
    fk_madresustituta INTEGER NOT NULL,
    fk_estado SMALLINT,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER
);


-- insercion 
CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriaredapoyo()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.RedApoyo_auditoria;

    INSERT INTO auditoria.RedApoyo_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_redapoyo,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.fk_persona,
        NEW.fk_madresustituta,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriaredapoyo
AFTER INSERT ON RedApoyo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriaredapoyo();


-- actualizacion
CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriaredapoyo()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.RedApoyo_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.RedApoyo_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_redapoyo,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.fk_persona,
        OLD.fk_madresustituta,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.RedApoyo_auditoria;

    INSERT INTO auditoria.RedApoyo_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_redapoyo,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.fk_persona,
        NEW.fk_madresustituta,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriaredapoyo
AFTER UPDATE ON RedApoyo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriaredapoyo();



-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriaredapoyo()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.RedApoyo_auditoria;

    INSERT INTO auditoria.RedApoyo_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_redapoyo,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.fk_persona,
        OLD.fk_madresustituta,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriaredapoyo
AFTER DELETE ON RedApoyo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriaredapoyo();


-- craecion de auditoria para la tabla hogar

CREATE TABLE auditoria.Hogar_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_hogar INTEGER,
    fecha_registro DATE NOT NULL,
    fecha_final DATE,
    fk_ciudad SMALLINT NOT NULL,
    barrio VARCHAR(30) NOT NULL,
    direccion VARCHAR(30) NOT NULL,
    estrato SMALLINT NOT NULL,
    num_habitaciones SMALLINT NOT NULL,
    descripcion TEXT NOT NULL,
    fk_estado SMALLINT NOT NULL,
    fk_madresustituta INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriahogar()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Hogar_auditoria;

    INSERT INTO auditoria.Hogar_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_hogar,
        NEW.fecha_registro,
        NEW.fecha_final,
        NEW.fk_ciudad,
        NEW.barrio,
        NEW.direccion,
        NEW.estrato,
        NEW.num_habitaciones,
        NEW.descripcion,
        NEW.fk_estado,
        NEW.fk_madresustituta,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriahogar
AFTER INSERT ON Hogar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriahogar();



-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriahogar()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Hogar_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Hogar_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_hogar,
        OLD.fecha_registro,
        OLD.fecha_final,
        OLD.fk_ciudad,
        OLD.barrio,
        OLD.direccion,
        OLD.estrato,
        OLD.num_habitaciones,
        OLD.descripcion,
        OLD.fk_estado,
        OLD.fk_madresustituta,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Hogar_auditoria;

    INSERT INTO auditoria.Hogar_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_hogar,
        NEW.fecha_registro,
        NEW.fecha_final,
        NEW.fk_ciudad,
        NEW.barrio,
        NEW.direccion,
        NEW.estrato,
        NEW.num_habitaciones,
        NEW.descripcion,
        NEW.fk_estado,
        NEW.fk_madresustituta,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriahogar
AFTER UPDATE ON Hogar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriahogar();


-- eliminacion
CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriahogar()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Hogar_auditoria;

    INSERT INTO auditoria.Hogar_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_hogar,
        OLD.fecha_registro,
        OLD.fecha_final,
        OLD.fk_ciudad,
        OLD.barrio,
        OLD.direccion,
        OLD.estrato,
        OLD.num_habitaciones,
        OLD.descripcion,
        OLD.fk_estado,
        OLD.fk_madresustituta,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriahogar
AFTER DELETE ON Hogar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriahogar();



-- creacion de la auditoria para la tabla ninio

CREATE TABLE auditoria.Ninio_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_ninio INTEGER,
    descripcion TEXT NOT NULL,
    barrio VARCHAR(35) NOT NULL,
    direccion TEXT NOT NULL,
    estrato SMALLINT NOT NULL,
    peso DECIMAL(5,2) NOT NULL,
    estatura DECIMAL(5,2) NOT NULL,
    fecha_registro DATE NOT NULL,
    fecha_salida DATE,
    motivo TEXT,
    fk_estado smallint NOT NULL,
    fk_persona INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditorianinio()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Ninio_auditoria;

    INSERT INTO auditoria.Ninio_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_ninio,
        NEW.descripcion,
        NEW.barrio,
        NEW.direccion,
        NEW.estrato,
        NEW.peso,
        NEW.estatura,
        NEW.fecha_registro,
        NEW.fecha_salida,
        NEW.motivo,
        NEW.fk_estado,
        NEW.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditorianinio
AFTER INSERT ON Ninio
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditorianinio();



-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditorianinio()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Ninio_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Ninio_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_ninio,
        OLD.descripcion,
        OLD.barrio,
        OLD.direccion,
        OLD.estrato,
        OLD.peso,
        OLD.estatura,
        OLD.fecha_registro,
        OLD.fecha_salida,
        OLD.motivo,
        OLD.fk_estado,
        OLD.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Ninio_auditoria;

    INSERT INTO auditoria.Ninio_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_ninio,
        NEW.descripcion,
        NEW.barrio,
        NEW.direccion,
        NEW.estrato,
        NEW.peso,
        NEW.estatura,
        NEW.fecha_registro,
        NEW.fecha_salida,
        NEW.motivo,
        NEW.fk_estado,
        NEW.fk_persona,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditorianinio
AFTER UPDATE ON Ninio
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditorianinio();



-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditorianinio()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Ninio_auditoria;

    INSERT INTO auditoria.Ninio_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_ninio,
        OLD.descripcion,
        OLD.barrio,
        OLD.direccion,
        OLD.estrato,
        OLD.peso,
        OLD.estatura,
        OLD.fecha_registro,
        OLD.fecha_salida,
        OLD.motivo,
        OLD.fk_estado,
        OLD.fk_persona,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditorianinio
AFTER DELETE ON Ninio
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditorianinio();


-- creacion de auditoria para la tabla relacion_familiar


CREATE TABLE auditoria.RelacionFamiliar_auditoria(
     id_auditoria INTEGER PRIMARY KEY,
     fk_ninio INTEGER not null,
     fk_parentesco INTEGER not null,
     convivencia BOOLEAN NOT NULL,
     padre_biologico BOOLEAN NOT NULL,
     tutor_legal BOOLEAN NOT NULL,
     fk_estado SMALLINT not null,
     tipo_operacion VARCHAR(35) NOT NULL,      
     usuario TEXT NOT NULL,                    
     fecha_momento TIMESTAMPTZ ,  
     fk_valorviejo INTEGER
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriarelacionfamiliar()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.RelacionFamiliar_auditoria;

    INSERT INTO auditoria.RelacionFamiliar_auditoria
    VALUES (
        pk_auditoria,
        NEW.fk_ninio,
        NEW.fk_parentesco,
        NEW.convivencia,
        NEW.padre_biologico,
        NEW.tutor_legal,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriarelacionfamiliar
AFTER INSERT ON RelacionFamiliar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriarelacionfamiliar();


-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriarelacionfamiliar()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.RelacionFamiliar_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.RelacionFamiliar_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.fk_ninio,
        OLD.fk_parentesco,
        OLD.convivencia,
        OLD.padre_biologico,
        OLD.tutor_legal,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.RelacionFamiliar_auditoria;

    INSERT INTO auditoria.RelacionFamiliar_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.fk_ninio,
        NEW.fk_parentesco,
        NEW.convivencia,
        NEW.padre_biologico,
        NEW.tutor_legal,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriarelacionfamiliar
AFTER UPDATE ON RelacionFamiliar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriarelacionfamiliar();




-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriarelacionfamiliar()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.RelacionFamiliar_auditoria;

    INSERT INTO auditoria.RelacionFamiliar_auditoria
    VALUES (
        pk_auditoria,
        OLD.fk_ninio,
        OLD.fk_parentesco,
        OLD.convivencia,
        OLD.padre_biologico,
        OLD.tutor_legal,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriarelacionfamiliar
AFTER DELETE ON RelacionFamiliar
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriarelacionfamiliar();



-- creacion de auditoria para Parentesco

CREATE TABLE auditoria.Parentesco_auditoria(
    id_auditoria INTEGER PRIMARY KEY,
    id_parentesco INTEGER,
    fk_tipoparentesco SMALLINT NOT NULL,    
    observaciones TEXT,
    fk_persona INTEGER NOT NULL,
    fk_estado SMALLINT not null,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
 
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriaparentesco()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Parentesco_auditoria;

    INSERT INTO auditoria.Parentesco_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_parentesco,
        NEW.fk_tipoparentesco,
        NEW.observaciones,
        NEW.fk_persona,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriaparentesco
AFTER INSERT ON Parentesco
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriaparentesco();


-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriaparentesco()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Parentesco_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Parentesco_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_parentesco,
        OLD.fk_tipoparentesco,
        OLD.observaciones,
        OLD.fk_persona,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Parentesco_auditoria;

    INSERT INTO auditoria.Parentesco_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_parentesco,
        NEW.fk_tipoparentesco,
        NEW.observaciones,
        NEW.fk_persona,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriaparentesco
AFTER UPDATE ON Parentesco
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriaparentesco();


-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriaparentesco()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Parentesco_auditoria;

    INSERT INTO auditoria.Parentesco_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_parentesco,
        OLD.fk_tipoparentesco,
        OLD.observaciones,
        OLD.fk_persona,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriaparentesco
AFTER DELETE ON Parentesco
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriaparentesco();



-- creacion de auditoria para tabla vinculo

CREATE TABLE auditoria.Vinculo_auditoria(
    id_auditoria INTEGER PRIMARY KEY,
    id_vinculo INTEGER,
    fk_madresustituta INTEGER NOT NULL,
    fk_ninio INTEGER NOT NULL,
    fecha_ingreso DATE NOT NULL,
    fecha_salida DATE,
    altura_final DECIMAL(5,2),
    peso_ingreso DECIMAL(5,2),
    peso_final DECIMAL(5,2),
    fk_estado SMALLINT not null,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
);

-- insercion
CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriavinculo()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Vinculo_auditoria;

    INSERT INTO auditoria.Vinculo_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_vinculo,
        NEW.fk_madresustituta,
        NEW.fk_ninio,
        NEW.fecha_ingreso,
        NEW.fecha_salida,
        NEW.altura_final,
        NEW.peso_ingreso,
        NEW.peso_final,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriavinculo
AFTER INSERT ON Vinculo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriavinculo();


-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriavinculo()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Vinculo_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Vinculo_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_vinculo,
        OLD.fk_madresustituta,
        OLD.fk_ninio,
        OLD.fecha_ingreso,
        OLD.fecha_salida,
        OLD.altura_final,
        OLD.peso_ingreso,
        OLD.peso_final,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Vinculo_auditoria;

    INSERT INTO auditoria.Vinculo_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_vinculo,
        NEW.fk_madresustituta,
        NEW.fk_ninio,
        NEW.fecha_ingreso,
        NEW.fecha_salida,
        NEW.altura_final,
        NEW.peso_ingreso,
        NEW.peso_final,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriavinculo
AFTER UPDATE ON Vinculo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriavinculo();



-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriavinculo()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Vinculo_auditoria;

    INSERT INTO auditoria.Vinculo_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_vinculo,
        OLD.fk_madresustituta,
        OLD.fk_ninio,
        OLD.fecha_ingreso,
        OLD.fecha_salida,
        OLD.altura_final,
        OLD.peso_ingreso,
        OLD.peso_final,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriavinculo
AFTER DELETE ON Vinculo
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriavinculo();


-- creacion de auditoria para la tabla comportamiento


CREATE TABLE auditoria.Comportamiento_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_comportamiento INTEGER,
    fecha_registro DATE NOT NULL,
    descripcion TEXT NOT NULL,
    observaciones TEXT,
    fk_ninio INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
);

-- insercion
CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriacomportamiento_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Comportamiento_auditoria;

    INSERT INTO auditoria.Comportamiento_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_comportamiento,
        NEW.fecha_registro,
        NEW.descripcion,
        NEW.observaciones,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriacomportamiento_auditoria
AFTER INSERT ON Comportamiento
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriacomportamiento_auditoria();



-- actualizacion
CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriacomportamiento_auditoria()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Comportamiento_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Comportamiento_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_comportamiento,
        OLD.fecha_registro,
        OLD.descripcion,
        OLD.observaciones,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Comportamiento_auditoria;

    INSERT INTO auditoria.Comportamiento_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_comportamiento,
        NEW.fecha_registro,
        NEW.descripcion,
        NEW.observaciones,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriacomportamiento_auditoria
AFTER UPDATE ON Comportamiento
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriacomportamiento_auditoria();


-- eliminacion
CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriacomportamiento_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Comportamiento_auditoria;

    INSERT INTO auditoria.Comportamiento_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_comportamiento,
        OLD.fecha_registro,
        OLD.descripcion,
        OLD.observaciones,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriacomportamiento_auditoria
AFTER DELETE ON Comportamiento
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriacomportamiento_auditoria();


-- creacion de auditoria para citas medicas


CREATE TABLE auditoria.CitasMedicas_auditoria(
    id_auditoria INTEGER PRIMARY KEY,
    id_citamedica integer,
    fecha_cita date not null,
    nombre_doctor varchar(45) not null,
    descripcion TEXT not null,
    observaciones TEXT,
    asitio BOOLEAN, 
    fk_ninio INTEGER not null,
    fk_especialidad SMALLINT,
    fk_estado SMALLINT not null,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
);

-- insercion

CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriacitasmedicas_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.CitasMedicas_auditoria;

    INSERT INTO auditoria.CitasMedicas_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_citamedica,
        NEW.fecha_cita,
        NEW.nombre_doctor,
        NEW.descripcion,
        NEW.observaciones,
        NEW.asitio,
        NEW.fk_ninio,
        NEW.fk_especialidad,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriacitasmedicas_auditoria
AFTER INSERT ON CitasMedicas
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriacitasmedicas_auditoria();


-- actualizacion
CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriacitasmedicas_auditoria()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.CitasMedicas_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.CitasMedicas_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_citamedica,
        OLD.fecha_cita,
        OLD.nombre_doctor,
        OLD.descripcion,
        OLD.observaciones,
        OLD.asitio,
        OLD.fk_ninio,
        OLD.fk_especialidad,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.CitasMedicas_auditoria;

    INSERT INTO auditoria.CitasMedicas_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_citamedica,
        NEW.fecha_cita,
        NEW.nombre_doctor,
        NEW.descripcion,
        NEW.observaciones,
        NEW.asitio,
        NEW.fk_ninio,
        NEW.fk_especialidad,
        NEW.fk_estado,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriacitasmedicas_auditoria
AFTER UPDATE ON CitasMedicas
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriacitasmedicas_auditoria();


-- eliminacion
CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriacitasmedicas_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.CitasMedicas_auditoria;

    INSERT INTO auditoria.CitasMedicas_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_citamedica,
        OLD.fecha_cita,
        OLD.nombre_doctor,
        OLD.descripcion,
        OLD.observaciones,
        OLD.asitio,
        OLD.fk_ninio,
        OLD.fk_especialidad,
        OLD.fk_estado,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriacitasmedicas_auditoria
AFTER DELETE ON CitasMedicas
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriacitasmedicas_auditoria();


-- creacion de auditoria para medicamentos

CREATE TABLE auditoria.Medicamentos_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_medicamento INTEGER,
    nombre VARCHAR(35) NOT NULL,
    descripcion TEXT,
    dosificacion INTEGER NOT NULL,
    frecuencia INTEGER NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    observaciones TEXT,
    fk_estado SMALLINT NOT NULL,
    fk_ninio INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
);

-- insercion
CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriacomedicamentos_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Medicamentos_auditoria;

    INSERT INTO auditoria.Medicamentos_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_medicamento,
        NEW.nombre,
        NEW.descripcion,
        NEW.dosificacion,
        NEW.frecuencia,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.observaciones,
        NEW.fk_estado,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriacomedicamentos_auditoria
AFTER INSERT ON Medicamentos
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriacomedicamentos_auditoria();


-- actualizacion

CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriacomedicamentos_auditoria()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Medicamentos_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Medicamentos_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_medicamento,
        OLD.nombre,
        OLD.descripcion,
        OLD.dosificacion,
        OLD.frecuencia,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.observaciones,
        OLD.fk_estado,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Medicamentos_auditoria;

    INSERT INTO auditoria.Medicamentos_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_medicamento,
        NEW.nombre,
        NEW.descripcion,
        NEW.dosificacion,
        NEW.frecuencia,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.observaciones,
        NEW.fk_estado,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriacomedicamentos_auditoria
AFTER UPDATE ON Medicamentos
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriacomedicamentos_auditoria();



-- eliminacion

CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriacomedicamentos_auditoria()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Medicamentos_auditoria;

    INSERT INTO auditoria.Medicamentos_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_medicamento,
        OLD.nombre,
        OLD.descripcion,
        OLD.dosificacion,
        OLD.frecuencia,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.observaciones,
        OLD.fk_estado,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriacomedicamentos_auditoria
AFTER DELETE ON Medicamentos
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriacomedicamentos_auditoria();


-- creacion de auditoria para actividades

CREATE TABLE auditoria.Actividades_auditoria (
    id_auditoria INTEGER PRIMARY KEY,
    id_actividad INTEGER,
    fk_actividadrealizada smallint,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    nombre_encargado VARCHAR(35) NOT NULL,
    descripcion TEXT NOT NULL,
    observaciones TEXT,
    fk_estado SMALLINT NOT NULL,
    fk_ninio INTEGER NOT NULL,
    tipo_operacion VARCHAR(35) NOT NULL,      
    usuario TEXT NOT NULL,                    
    fecha_momento TIMESTAMPTZ ,  
    fk_valorviejo INTEGER     
);

-- insercion
CREATE OR REPLACE FUNCTION auditoria.funcioninsertar_auditoriaactividad()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Actividades_auditoria;

    INSERT INTO auditoria.Actividades_auditoria
    VALUES (
        pk_auditoria,
        NEW.id_actividad,
        NEW.fk_actividadrealizada,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.nombre_encargado,
        NEW.descripcion,
        NEW.observaciones,
        NEW.fk_estado,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggerinsertar_auditoriaactividad
AFTER INSERT ON Actividades
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioninsertar_auditoriaactividad();


-- actualizacion
CREATE OR REPLACE FUNCTION auditoria.funcionactualizar_auditoriaactividad()
RETURNS trigger AS $$
DECLARE
    pknueva_auditoria INTEGER;
    pkvieja_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pkvieja_auditoria
    FROM auditoria.Actividades_auditoria;

    -- Registro anterior
    INSERT INTO auditoria.Actividades_auditoria
    VALUES (
        pkvieja_auditoria,
        OLD.id_actividad,
        OLD.fk_actividadrealizada,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.nombre_encargado,
        OLD.descripcion,
        OLD.observaciones,
        OLD.fk_estado,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    -- Registro nuevo
    SELECT MAX(id_auditoria) + 1
    INTO pknueva_auditoria
    FROM auditoria.Actividades_auditoria;

    INSERT INTO auditoria.Actividades_auditoria
    VALUES (
        pknueva_auditoria,
        NEW.id_actividad,
        NEW.fk_actividadrealizada,
        NEW.fecha_inicio,
        NEW.fecha_final,
        NEW.nombre_encargado,
        NEW.descripcion,
        NEW.observaciones,
        NEW.fk_estado,
        NEW.fk_ninio,
        TG_OP,
        current_user,
        now(),
        pkvieja_auditoria
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggeractualizar_auditoriaactividad
AFTER UPDATE ON Actividades
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcionactualizar_auditoriaactividad();


-- eliminacion
CREATE OR REPLACE FUNCTION auditoria.funcioneliminar_auditoriaactividad()
RETURNS trigger AS $$
DECLARE
    pk_auditoria INTEGER;
BEGIN
    SELECT COALESCE(MAX(id_auditoria) + 1, 1)
    INTO pk_auditoria
    FROM auditoria.Actividades_auditoria;

    INSERT INTO auditoria.Actividades_auditoria
    VALUES (
        pk_auditoria,
        OLD.id_actividad,
        OLD.fk_actividadrealizada,
        OLD.fecha_inicio,
        OLD.fecha_final,
        OLD.nombre_encargado,
        OLD.descripcion,
        OLD.observaciones,
        OLD.fk_estado,
        OLD.fk_ninio,
        TG_OP,
        current_user,
        now(),
        NULL
    );

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER triggereliminar_auditoriaactividad
AFTER DELETE ON Actividades
FOR EACH ROW
EXECUTE FUNCTION auditoria.funcioneliminar_auditoriaactividad();


-- creacion de vistas

-- vista para mostrar el total de niños por madre en un vinculo que este activo.

create view TotalNiniosMadre as
select madre.id_madresustituta, count(v.fk_ninio) as Total from madresustituta madre
inner join vinculo v on madre.id_madresustituta=v.fk_madresustituta
where v.fk_estado=1
group by madre.id_madresustituta
order by madre.id_madresustituta;

-- vista para mostrar informacion de la madre cedula,( nombre + apellido de la madre), edad, descripcion,cantidad de niños actuales, 
-- tiempo de experiencia como madre,telefono, correo_electronico estado

create or replace view informacionBasicaMadre as
select DISTINCT p.numero_identificacion as Cedula, concat(p.nombre_completo,' ',p.apellido_completo) as "Nombre Completo",
calcular_edad(p.fecha_nacimiento) as Edad, madre.descripcion,tnmadre.total,
calcular_experiencia(madre.fecha_final,madre.fecha_inicio) as Experiencia,
p.telefono as Telefono, p.correo_electronico as Correo, t.nombre_estado
from madresustituta madre 
inner join persona p on madre.fk_persona=p.id_persona
inner join tipoestado t on madre.fk_estado=t.id_tipoestado
inner join vinculo v on madre.id_madresustituta=v.fk_madresustituta and v.fk_estado=1
inner join totalniniosmadre tnmadre on tnmadre.id_madresustituta=madre.id_madresustituta
order by tnmadre.total;



create or replace view informacionBasicaninios as
select distinct
p.numero_identificacion, td.nombre_tipodocumento, concat(p.nombre_completo,' ',p.apellido_completo) as "Nombre Completo",
calcular_edad(p.fecha_nacimiento) as Edad, n.descripcion, n.peso, n.estatura, n.motivo,
funcion_calcularIMC(n.peso,n.estatura) as IMC, concat(p2.nombre_completo,' ',p2.apellido_completo) as "Nombre Madre Sustituta"
,madre.id_madresustituta
from ninio n inner join persona p on p.id_persona=n.fk_persona
inner join tipodocumento td on td.id_tipodocumento=p.fk_tipodocumento
inner join vinculo v on n.id_ninio=v.fk_ninio
inner join madresustituta madre on madre.id_madresustituta=v.fk_madresustituta
inner join persona p2 on madre.fk_persona=p2.id_persona;





-- vista para mostrar informacion basica de un vinculo
-- la informacion será id del vinculo,nombre_completo madre, nombre completo ninio, peso_ingreso, peso_final, altura final, clasificacion de peso, fk_estado

create or replace view informacionbasicavinculo as
select distinct
v.id_vinculo,concat(p.nombre_completo,' ',p.apellido_completo) as "Nombre Completo Ninio",
concat(p2.nombre_completo,' ',p2.apellido_completo) as "Nombre Completo Madre",
p.numero_identificacion as "Numero Identificacion",
v.peso_ingreso ,v.peso_final,v.altura_final, clasificar_cambio_peso(v.peso_ingreso,v.peso_final) as "Diferencia de Peso",
t.nombre_estado,madre.id_madresustituta,n.id_ninio

from vinculo v inner join ninio n on v.fk_ninio=n.id_ninio
inner join persona p on n.fk_persona=p.id_persona
inner join madresustituta madre on madre.id_madresustituta=v.fk_madresustituta
inner join persona p2 on madre.fk_persona=p2.id_persona
inner join tipoestado t on v.fk_estado=t.id_tipoestado;


-- vista para ver la informacion basica de una red de apoyo:
CREATE OR REPLACE VIEW vista_red_apoyo_basica AS 
SELECT 
    p.id_persona,
    p.nombre_completo,
    p.apellido_completo,
    p.numero_identificacion,
    p.telefono,
    p.correo_electronico,
    ra.fecha_inicio,
    ra.fecha_final,
    ra.fk_madresustituta,
    ra.fk_estado,
    ra.id_redapoyo
FROM 
    persona p
INNER JOIN 
    redapoyo ra ON p.id_persona = ra.fk_persona;


-- creacion de usuarios:

-- usuario administrador
CREATE USER admin WITH PASSWORD 'admin123';
GRANT CONNECT ON DATABASE bienestarfamiliar TO admin;
GRANT CREATE ON SCHEMA public TO admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA auditoria TO admin;
GRANT USAGE, CREATE ON SCHEMA auditoria TO admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA auditoria TO admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA auditoria TO admin;
GRANT ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA auditoria TO admin;


-- usuario madre sustituta
CREATE USER madresustituta WITH PASSWORD 'madresustituta123';
GRANT CONNECT ON DATABASE bienestarfamiliar TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON vinculo TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON comportamiento TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON actividades TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON medicamentos TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON citasmedicas TO madresustituta;
GRANT SELECT ON redapoyo to madresustituta;
GRANT SELECT ON ninio TO madresustituta;
GRANT SELECT ON tipoestado to madresustituta;
GRAN SELECT ON tipoespecialidad to madresustituta;
GRANT SELECT ON actividadrealizada to madresustituta;
GRANT USAGE, SELECT ON SEQUENCE Sequencia_comportamiento TO madresustituta;
GRANT USAGE, SELECT ON SEQUENCE Sequencia_citamedica TO madresustituta;
GRANT USAGE, SELECT ON SEQUENCE Sequencia_actividad TO madresustituta;
GRAN USAGE,SELECT ON SQUENCE Sequencia_medicamentos to madresustituta;
GRANT USAGE ON SCHEMA auditoria TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON auditoria.comportamiento_auditoria TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON auditoria.medicamentos_auditoria TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON auditoria.actividades_auditoria TO madresustituta;
GRANT SELECT, INSERT, UPDATE, DELETE ON auditoria.citasmedicas_auditoria TO madresustituta;




GRANT SELECT ON persona TO madresustituta;
GRANT SELECT ON informacionbasicaninios to madresustituta;
GRANT SELECT ON informacionbasicavinculo to madresustituta;
GRANT SELECT ON informacionbasicamadre to madresustituta;
GRANT SELECT ON vista_red_apoyo_basica to madresustituta;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO madresustituta;






-- usuario parentesco
CREATE USER parentesco WITH PASSWORD 'parentesco123';
GRANT CONNECT ON DATABASE bienestarfamiliar TO parentesco;
GRANT SELECT ON comportamiento TO parentesco;
GRANT SELECT ON medicamentos TO parentesco;
GRANT SELECT ON informacionbasicaninios to parentesco;
GRANT SELECT ON informacionbasicamadre to parentesco;
GRANT SELECT ON informacionbasicavinculo to parentesco;

-- usuario red de apoyo

CREATE USER redapoyo WITH PASSWORD 'redapoyo123';
GRANT CONNECT ON DATABASE bienestarfamiliar TO redapoyo;
GRANT SELECT ON vinculo TO redapoyo;
GRANT SELECT ON comportamiento TO redapoyo;
GRANT SELECT ON actividades TO redapoyo;
GRANT SELECT ON medicamentos TO redapoyo;
GRANT SELECT ON citasmedicas TO redapoyo;
GRANT SELECT ON informacionbasicaninios to redapoyo;
GRANT SELECT ON informacionbasicamadre to redapoyo;
GRANT SELECT ON informacionbasicavinculo to redapoyo;



-- ver permisos de un usuario
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public' and grantee='redapoyo';









