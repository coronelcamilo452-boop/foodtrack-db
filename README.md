# foodtrack-db

\# FoodTrack DB



Esquema relacional inicial de \*\*FoodTrack\*\*, una plataforma para gestionar las operaciones de foodtrucks en distintos puntos de una ciudad. El proyecto se implementó en \*\*Microsoft SQL Server\*\*, usando \*\*DBeaver\*\* como cliente y \*\*Git/GitHub\*\* para versionar los scripts.



\## Estructura del repositorio



```

foodtrack-db/

├── scripts/   Scripts SQL del esquema (se ejecutan en orden numérico)

├── data/      Archivos CSV con los datos de ejemplo

└── README.md  Descripción del proyecto

```



\## Modelo de datos



| Tabla | Descripción |

|---|---|

| `foodtrucks` | Foodtrucks registrados (nombre, tipo de cocina, ciudad) |

| `locations` | Ubicaciones donde opera cada foodtruck, por fecha |

| `products` | Menú de cada foodtruck, con precio y stock |

| `orders` | Pedidos realizados en cada foodtruck |

| `order\_items` | Detalle de cada pedido (producto y cantidad) |



\### Relaciones



\- Un foodtruck tiene muchas ubicaciones, muchos productos y muchos pedidos (uno a muchos).

\- Un pedido incluye varios productos y un producto aparece en varios pedidos (muchos a muchos), resuelto con la tabla intermedia `order\_items`.



```

foodtrucks ──< locations

foodtrucks ──< products ──< order\_items >── orders >── foodtrucks

```



\### Restricciones principales



\- Claves primarias en todas las tablas.

\- Claves foráneas entre tablas relacionadas.

\- `NOT NULL` en los campos obligatorios.

\- `CHECK` para evitar precios menores o iguales a 0, stock negativo y cantidades menores o iguales a 0.

\- `DEFAULT` en `stock` (0) y en `status` de los pedidos (`pendiente`).



\## Scripts



Ejecutar en este orden, ya que las tablas dependen unas de otras:



1\. `01\_create\_base\_tables.sql`: crea `foodtrucks`, `locations` y `products`.

2\. `02\_create\_orders.sql`: crea `orders` y `order\_items`.

3\. `03\_alter\_orders.sql`: agrega la columna `comentarios` a `orders` (evolución del esquema).



\## Cómo usarlo



1\. Crear la base de datos en SQL Server: `CREATE DATABASE FoodTrack;`

2\. Abrir cada script en SSMS o DBeaver y ejecutarlos en orden.

3\. Los archivos de la carpeta `data/` contienen los datos de ejemplo en formato CSV.



\## Herramientas



\- Microsoft SQL Server 2025 Express

\- DBeaver Community y SQL Server Management Studio

\- Git y GitHub

