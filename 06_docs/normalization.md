# Normalización a 3FN

- **1FN**: Tablas con valores atómicos, sin repetición de grupos.
- **2FN**: Atributos dependen completamente de la clave (no parcial).
- **3FN**: No hay dependencias transitivas de atributos no-clave.

### Aplicación
- `clientes`, `productos`, `pedidos`, `pedido_items` separan responsabilidades.
- `pedido_items` resuelve N:M entre `pedidos` y `productos` y guarda `precio_unitario` histórico.
- `stock` en `productos` es una desnormalización controlada para rendimiento; consistencia garantizada con transacciones.
