# Informe de pruebas — Scripts DDL y DML

**Responsable:** José Morazán (Compañero 4)
**Fecha:** 30 de noviembre de 2026
**Entorno:** MySQL 8.0

## Resumen

| Prueba | Resultado |
|---|---|
| Creación de la base de datos `almacen_db` | ✅ Correcto |
| Creación de las 5 tablas | ❌ Error (ver hallazgo 1) → ✅ Correcto tras la corrección |
| Inserción de datos de prueba (DML) | ✅ Correcto tras la corrección |
| Restricciones CHECK | ✅ Funcionan |
| Llaves foráneas | ✅ Funcionan |
| Caracteres con tilde (utf8mb4) | ✅ Correcto |

## Registros insertados

| Tabla | Registros |
|---|---|
| Categorias | 3 |
| proveedores | 3 |
| Usuarios | 3 |
| Productos | 9 |
| MovimientosInventario | 12 (9 entradas, 3 salidas) |

## Hallazgos

### 1. Error en la llave foránea de `Productos` (crítico)
La tabla se crea como `proveedores` (minúscula), pero la llave foránea hace referencia a `Proveedores` (mayúscula).

```
ERROR 1824 (HY000): Failed to open the referenced table 'Proveedores'
```

En Linux/Mac MySQL distingue mayúsculas en nombres de tablas, por lo que no se crean `Productos` ni `MovimientosInventario`, y el DML falla. En Windows no se nota.

**Corrección:** cambiar `Proveedores(id_proveedor)` por `proveedores(id_proveedor)`.

### 2. Campos que deberían ser únicos (mejora)
Se pueden repetir `sku` en Productos y `username` / `correo` en Usuarios. Se recomienda agregar `UNIQUE`.

### 3. Script no re-ejecutable (mejora)
Al correr el DDL dos veces da `ERROR 1007: database exists`. Se recomienda `CREATE DATABASE IF NOT EXISTS`.

## Pruebas de restricciones

| Prueba | Error esperado | Resultado |
|---|---|---|
| Precio de compra negativo | CHECK | ✅ Rechazado (ERROR 3819) |
| Tipo de movimiento `'X'` | CHECK | ✅ Rechazado (ERROR 3819) |
| Cantidad = 0 | CHECK | ✅ Rechazado (ERROR 3819) |
| Categoría inexistente (99) | FOREIGN KEY | ✅ Rechazado (ERROR 1452) |
| Usuario inexistente (99) | FOREIGN KEY | ✅ Rechazado (ERROR 1452) |

## Evidencia
- Script de pruebas: `02_Pruebas_Validacion.sql`
- Script DDL corregido: `01_Crear_Base_Datos_y_Tablas_CORREGIDO.sql`
- Capturas: carpeta `Capturas/` (consola de MySQL 8.0 en Linux)
