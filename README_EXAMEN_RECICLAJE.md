# Sistema de Gestión de Reciclaje

Este módulo transforma el proyecto MVC en una solución ambiental para registrar materiales reciclables, calcular puntos, consultar estadísticas y canjear recompensas.

## Requisitos del examen cubiertos

| Requisito | Evidencia |
|---|---|
| Modelado de entidades | `Models/ReciclajeModels.cs` y `ENTREGABLE_EXAMEN_RECICLAJE.md` |
| Diseño SQL | `Database/SistemaReciclaje.sql` |
| Claves y relaciones | Cinco tablas con PK, FK, restricciones y normalización |
| Página web | Vistas Razor, `Content/Site.css` y JavaScript de formularios |
| POO | Métodos `CalcularPuntos` y `PuedeCanjear`, entidades encapsuladas y lógica separada |
| Estadísticas | Procedimientos `Estadisticas_Resumen` y `Estadisticas_PorMaterial` |
| Puntos | `RegistroReciclaje_Guardar` calcula y suma puntos automáticamente |
| Recompensas | `Recompensa` y procedimiento `Canje_Realizar` |
| Pseudocódigo y justificación | `ENTREGABLE_EXAMEN_RECICLAJE.md` |

## Instalación

Ejecuta `Database/SistemaReciclaje.sql` en SQL Server Management Studio. El script crea la base `SistemaReciclaje`, las tablas, los procedimientos, materiales iniciales, recompensas iniciales y el usuario de prueba.

En `Proyecto N2/Web.config`, configura el servidor SQL Server. La base debe quedar como `SistemaReciclaje`:

```xml
connectionString="Server=TU_SERVIDOR;Database=SistemaReciclaje;Integrated Security=True;TrustServerCertificate=True;"
```

Abre el proyecto en Visual Studio, restaura paquetes NuGet, recompila y ejecuta. Entra a `/Cuenta/Login` con:

```text
Correo: admin@reciclaje.local
Contraseña: 123456
```

## Orden para la demostración

Primero se inicia sesión y se abre el panel de reciclaje. Después se registra una entrega seleccionando el usuario, el material, los kilogramos y la fecha. El procedimiento calcula los puntos, guarda el registro y actualiza el saldo del usuario. En el panel se observan los kilos totales, los puntos generados, la cantidad de entregas y el resumen por material.

Luego se abre el catálogo de recompensas, se selecciona el usuario y se intenta realizar un canje. El sistema valida que existan puntos y stock, registra el canje, descuenta los puntos y disminuye el inventario de la recompensa.

## Usuario de prueba

El usuario inicial es `admin@reciclaje.local` con contraseña `123456`. En un entorno real la contraseña debería almacenarse con hash; para la demostración académica se deja como texto de prueba para que el flujo sea fácil de verificar.

## Archivos teóricos

`ENTREGABLE_EXAMEN_RECICLAJE.md` contiene la justificación ambiental, las entidades, las relaciones, el pseudocódigo y la explicación de POO. `diagrama_reciclaje.mmd` es el diagrama entidad-relación editable y `diagrama_reciclaje.png` es su versión visual.
