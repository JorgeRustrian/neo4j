# Sección 1 – Conceptos Fundamentales

 Define	qué	es	una	base	de	datos	basada	en	grafos	y	menciona	dos	ventajas	sobre	una	
 base	relacional	tradicional.

Es una base de datos no relacional. Almacena la informacion mediante nodos, aristas y propiedades. Los nodos representaN entidades,
las propiedades son caracteristicas que definen estos nodos, y las aristas representan conexiones entre estos nodos.
Estas bases de datos son utiles cuando se trabajan elementos con una alta codependencia. Por ejemplo en una red social
los usuarios son los nodos, las propiedades son edad, ubicacion, escuela, etc. y las aristas podrian indicar quien sigue a quien o quien es amigo de quien. Una ventaja frente a una base de datos relacional es la flexibilidad. Permite escalar y agregar una gran cantidad de nodos sin modificar sustancialemnete la estructura original, por lo que su escalabilidad es amplia a la hora de agregar nuevos nodos. 
Otra ventaja es la forma en que se recorren los nodos. Es mucho mas eficiente recorrelos en una base de datos de grafos al no necesitar 
multiples joins como se utilizan en una base de datos relacional. 

 Explica	brevemente	qué	tipo de	problemas resuelve	Redis	y	por	qué	se	clasifica	como	una	base	de	datos clave-valor
 Redis ofrece una gran ventaja al guardar los datos en el almacenamiento cache. Esto significa que el ssitem no debe ir directamente al 
 almacenamiento principal para obtener datos, lo que facilita la obtencion de los datos. Es sumamente util cuando se reuieren datos en tiempo real y un tiempo de respuesta muy bajo. Se clasifica  clave-valor debido a que almacena los datos en este formato para acceder a ellos d eforma rapida, una clave que es el identificador unico y un valor que puede ser objeto, lista, hashes, numeros, etc.
 Este es otro factor que lo hace muy rapido al acceder a los datos mediante una clave unica, la busqueda es mas rapida y consume menos recursos.


¿Cuál	es	la	diferencia	entre	un	nodo	y	una	relación	en	Neo4j?
Uno nodo representa un elemento por ejemplo un producto, una persona, una ciudad
y la relacion representa una conexion que existe entre 2 o mas nodos. Ademas de indicar que funcion cumple esa relacion
por ejemplo una persona vive en la ciudad de Guatemala. En este ejemplo se tienen 2 nodos, ciudad y persona, y ambos tienen relacion mediante la relacion de que dicha persona vive en la susodicha ciudad. 

Describe	qué	son	las	propiedades	en	Neo4j	y	cómo	pueden	aplicarse	a	un	modelo	de	
red	social
Cada nodo del grafo cuenta con propiedades que lo describen. Estos valores se almacenan en pares clave-valor. 
Donde la clave es el nombre del atributo y el valor es el dato asociado. Por ejemplo un nodo persona puede tener propiedades 
nombre, edad, sexo (clave) y Jorge, 21, masculino (valor). En este caso los nodos no son los unicos exclusivos con propiedades
las relaciones tambien pueden tener propiedades del mismo tipo clave-valor. Por ejemplo la relacion entre 2 usuarios que se siguen mutuamente  de una app podria estar ligada a la fecha desde que ambos se siguen por lo que la clave seria fecha y el valor seria la fecha en donde se siguieron mutuamente.

# Modelo de Grafo: Red  de Estudiantes

## Nodos

**Estudiantes:**
- Ana Rodriguez
- Luis Maldonado
- Juan Perez
- Pedro Perez

**Grupos de Estudio:**
- Grupo A (tema: Bases de Datos)
- Grupo B (tema: Matemáticas)

**Cursos:**
- Base de Datos 2
- Matemáticas

**Profesores:**
- Andres Perez (Sistemas Distribuidos)
- Carlos Garcia (Física 3)

---

## Relaciones

### Entre estudiantes (`SIGUE`)
- Ana Rodriguez → Luis Maldonado

### Estudiante → Grupo (`PERTENECE_A`)
- Ana Rodriguez → Grupo A
- Juan Perez → Grupo A

### Grupo → Curso (`ASOCIADO_A`)
- Grupo A → Base de Datos 2
- Grupo B → Matemáticas

### Estudiante → Profesor (`RECOMIENDA`)
- Ana Rodriguez → Carlos Garcia
- Luis Maldonado → Carlos Garcia


---

