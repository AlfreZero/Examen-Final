# Sistema de Gestión de Reciclaje

## Alcance

El sistema permitirá registrar usuarios, materiales reciclables y entregas de material. Cada entrega se asociará a un usuario y a un material, calculará puntos según los kilogramos registrados y permitirá consultar estadísticas de reciclaje. Los puntos acumulados podrán utilizarse para canjear recompensas.

## Entidades

| Entidad | Propósito | Atributos principales |
|---|---|---|
| Usuario | Persona que participa en el programa | UsuarioID, Nombre, Correo, Telefono, Clave, PuntosDisponibles |
| Material | Tipo de residuo reciclable | MaterialID, Nombre, Categoria, PuntosPorKg, Activo |
| RegistroReciclaje | Entrega realizada por un usuario | RegistroID, UsuarioID, MaterialID, CantidadKg, FechaRegistro, Observaciones |
| Recompensa | Beneficio disponible para canjear | RecompensaID, Nombre, Descripcion, PuntosNecesarios, Stock, Activa |
| Canje | Uso de puntos para obtener una recompensa | CanjeID, UsuarioID, RecompensaID, FechaCanje, PuntosUsados, Estado |

## Reglas de negocio

1. La cantidad reciclada debe ser mayor que cero.
2. Los puntos de un registro se calculan como `CantidadKg * PuntosPorKg`.
3. Al guardar un registro se suman los puntos calculados al usuario.
4. Solo se permiten canjes si el usuario tiene puntos suficientes, la recompensa está activa y existe stock.
5. Al confirmar un canje se descuentan los puntos y se reduce el stock.
6. Los materiales y recompensas inactivos no se muestran para nuevas operaciones.
7. Los registros no se eliminan físicamente cuando ya afectan el historial; se pueden consultar y filtrar por fecha.

## Flujo principal

El usuario inicia sesión y entra al panel. Puede consultar materiales, registrar una entrega indicando material y kilogramos, revisar sus puntos y consultar estadísticas. Desde el catálogo de recompensas puede seleccionar una recompensa. El sistema valida puntos y stock, confirma el canje y actualiza ambos valores.

## POO que se demostrará

Cada entidad será una clase con propiedades privadas o encapsuladas mediante propiedades públicas, constructores y métodos de comportamiento. La lógica de negocio estará separada de los controladores. Se utilizarán clases de servicio para calcular puntos, validar canjes y generar estadísticas, aplicando encapsulamiento, responsabilidad única y composición entre objetos.

## Módulos web

El sistema tendrá login, panel principal, mantenimiento de usuarios, materiales y recompensas, registro de reciclaje, consulta de puntos, catálogo de recompensas, canjes y estadísticas. La interfaz se desarrollará con HTML/Razor, CSS y JavaScript para validar formularios y actualizar indicadores visuales.
