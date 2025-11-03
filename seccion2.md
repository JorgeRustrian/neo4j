### Propón	tres	claves	Redis	que	podrían	existir	en	ConnectU	y	explica	el	tipo	de	valor	que	guardarían	(STRING,	LIST,	SET,	HASH)
1. Una clave podria ser usuario:2023001:perfil y el tipo de valor que guardarian seria hash, ya que almacena varios campos y valores dentro de  la misma clave
2. usuario:2023001:cursos_visitados seria la segunda clave y el tipo de valor seria list, ya que los cursos visitados se pueden guardar en una lista
3. usuario:2023001:nombre seria la tercera clave y el tipo de valor seria 
String, ya que solo es un unico campo


### 2.	Muestra	cómo	podrías	almacenar	y	recuperar:
- a)	Los	últimos	5	cursos	visitados	por	un	estudiante

LPUSH estudiante:2023001:cursos_visitados "Bases de Datos II"


LPUSH estudiante:2023001:cursos_visitados "Matemáticas Aplicadas"


LPUSH estudiante:2023001:cursos_visitados "Redes de Computadoras"


LPUSH estudiante:2023001:cursos_visitados "Inteligencia Artificial"


LPUSH estudiante:2023001:cursos_visitados "Sistemas Distribuidos"

LTRIM estudiante:2023001:cursos_visitados 0 4


LRANGE estudiante:2023001:cursos_visitados 0 4


- b)	Los	3	grupos	más	populares	del	momento.
ZADD grupos_populares 150 "Grupo A"


ZADD grupos_populares 120 "Grupo B"


ZADD grupos_populares 90 "Grupo C"


ZADD grupos_populares 80 "Grupo D"

ZREVRANGE grupos_populares 0 2 WITHSCORES

### ¿Por	qué	Redis	es	útil	en	conjunto	con	Neo4j	en	este	caso?
Redis actúa como una memoria temporal ultrarrápida para operaciones inmediatas,
mientras que Neo4j es la base principal para las relaciones complejas del modelo.
Juntos logran un sistema que es veloz, escalable y con datos relacionales precisos.