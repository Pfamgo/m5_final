# MÓDULO 5 – BASES DE DATOS RELACIONALES

SISTEMA DE BASE DE DATOS RELACIONAL PARA UN **E-COMMERCE**, IMPLEMENTADO EN SQLITE.

---

## DESCRIPCIÓN GENERAL DE LA BASE DE DATOS

MODELA LA INFORMACIÓN NECESARIA PARA GESTIONAR UNA TIENDA EN LÍNEA A TRAVÉS DE **6 TABLAS**:

| TABLA | FUNCIÓN |
|-------|---------|
| `usuarios` | CLIENTES Y ADMINISTRADORES (ROL: `admin` / `cliente`) |
| `categorias` | CLASIFICACIÓN DE PRODUCTOS |
| `productos` | CATÁLOGO CON PRECIO Y FK A CATEGORÍA |
| `stock` | DISPONIBILIDAD POR PRODUCTO (RELACIÓN 1:1 CON PRODUCTOS) |
| `pedidos` | ÓRDENES DE COMPRA POR USUARIO CON ESTADO Y TOTAL |
| `detalle_pedidos` | PRODUCTOS, CANTIDADES Y PRECIO UNITARIO POR PEDIDO |

EL ESQUEMA INCLUYE **LLAVES PRIMARIAS**, **LLAVES FORÁNEAS** Y **RESTRICCIONES CHECK** (`precio > 0`, `cantidad >= 0`, `rol IN ('admin','cliente')`, ESTADOS VÁLIDOS). LA CONSISTENCIA EN OPERACIONES CRÍTICAS SE GARANTIZA MEDIANTE **TRANSACCIONES** (`BEGIN`/`COMMIT`).

---

## ORDEN DE EJECUCIÓN DE LOS SCRIPTS

- 1. CREAR BASE DE DATOS Y EJECUTAR ESQUEMA

- 2. CARGAR DATOS DE EJEMPLO

- 3. EJECUTAR CONSULTAS DE INFORMACIÓN

- 4. EJECUTAR OPERACIÓN TRANSACCIONAL 

---

## EVIDENCIA DE EJECUCIÓN DE ALGUNAS CONSULTAS

### PRODUCTOS CON SU CATEGORIA

```
Auriculares Bluetooth    40000  Electrónica
Cargador Portátil        20000  Electrónica
Teclado Mecánico         50000  Electrónica
Camiseta Algodón         10000  Ropa
Chaqueta Impermeable     35000  Ropa
Zapatillas Running       80000  Ropa
Lámpara de Mesa          35000  Hogar
Set de Sartenes          85000  Hogar
Pelota de Fútbol         30000  Deportes
Pesas 2kg                15000  Deportes
```

### BUSQUEDA DE PRODUCTOS POR NOMBRE

```
sqlite3 ecommerce.db "SELECT * FROM productos WHERE nombre LIKE '%zapatillas%';"

6|Zapatillas Running|Zapatillas ligeras para correr|80000|2|2026-06-25 13:22:30
```

### PRODUCTOS DE UN PEDIDO
```
Pedido 1 | Auriculares Bluetooth | 1 × $40000  = $40000
Pedido 1 | Camiseta Algodón      | 2 × $10000  = $10000
                                   Total:        $50000
```


