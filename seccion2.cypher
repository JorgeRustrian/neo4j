// Este archivo contiene la parte A de la seccion 2.
// Crear nodos
CREATE (ana:Estudiante {nombre: "Ana Rodriguez", carnet: "2023001", carrera: "Ingenieria"});
CREATE (luis:Estudiante {nombre: "Luis Maldonado", carnet: "2023002", carrera: "Ingenieria"});
CREATE (juan:Estudiante {nombre: "Juan Perez", carnet: "202404318", carrera: "Ingenieria"});
CREATE (pedro:Estudiante {nombre: "Pedro Perez", carnet: "202404321", carrera: "Ingenieria"});

CREATE (grupoA:GrupoDeEstudio {nombre: "Grupo A", tema: "Bases de Datos"});
CREATE (grupoB:GrupoDeEstudio {nombre: "Grupo B", tema: "Matematicas"});

CREATE (cursoBD:Curso {nombre: "Base de Datos 2", codigo: "BD102", semestre: 2});
CREATE (cursoM:Curso {nombre: "Matematicas", codigo: "M102", semestre: 4});

CREATE (profPerez:Profesor {nombre: "Andres Perez", clase: "Sistemas Distribuidos"});
CREATE (profCarlos:Profesor {nombre: "Carlos Garcia", clase: "Fisica 3"});

// Crear relaciones
MATCH (ana:Estudiante {nombre: "Ana Rodriguez"}), (luis:Estudiante {nombre: "Luis Maldonado"})
CREATE (ana)-[:SIGUE]->(luis);

MATCH (ana:Estudiante {nombre: "Ana Rodriguez"}), (grupoA:GrupoDeEstudio {nombre: "Grupo A"})
CREATE (ana)-[:PERTENECE_A]->(grupoA);

MATCH (juan:Estudiante {nombre: "Juan Perez"}), (grupoA:GrupoDeEstudio {nombre: "Grupo A"})
CREATE (juan)-[:PERTENECE_A]->(grupoA);

MATCH (grupoA:GrupoDeEstudio {nombre: "Grupo A"}), (cursoBD:Curso {nombre: "Base de Datos 2"})
CREATE (grupoA)-[:ASOCIADO_A]->(cursoBD);

MATCH (ana:Estudiante {nombre: "Ana Rodriguez"}), (profCarlos:Profesor {nombre: "Carlos Garcia"})
CREATE (ana)-[:RECOMIENDA]->(profCarlos);

MATCH (luis:Estudiante {nombre: "Luis Maldonado"}), (profCarlos:Profesor {nombre: "Carlos Garcia"})
CREATE (luis)-[:RECOMIENDA]->(profCarlos);

// Este codigo trae los estudiantes que recomiendan a carlos garcia, grupos de estudio asignados al curso bases de datos 2 y estudiantes que pertenecen al mismo grupo de Juan Perez
MATCH (juan:Estudiante {nombre: "Juan Perez"})-[:PERTENECE_A]->(g:GrupoDeEstudio)<-[:PERTENECE_A]-(compañero:Estudiante)
WHERE compañero.nombre <> "Juan Perez"
RETURN DISTINCT compañero.nombre AS Compañero, g.nombre AS Grupo;


MATCH (g:GrupoDeEstudio)-[:ASOCIADO_A]->(c:Curso {nombre: "Base de Datos 2"})
RETURN DISTINCT g.nombre AS Grupo, g.tema AS Tema;

MATCH (e:Estudiante)-[:RECOMIENDA]->(p:Profesor {nombre: "Carlos Garcia"})
RETURN COUNT(DISTINCT e) AS CantidadEstudiantesQueRecomiendan;
