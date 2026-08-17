# Entregable teórico: Sistema de Gestión de Reciclaje

## 1. Justificación de la elección

Elegí el Sistema de Gestión de Reciclaje porque permite relacionar directamente la programación con una problemática ambiental cotidiana. La aplicación facilita que una comunidad registre sus materiales reciclables, mida cuántos kilogramos recupera y motive la participación mediante un sistema de puntos y recompensas. Elegí esta opción sobre el monitoreo ambiental y la gestión energética porque puedo desarrollar una solución funcional completa con datos verificables sin depender de sensores físicos o dispositivos IoT.

El sistema aporta valor ambiental porque transforma una acción individual —separar y entregar residuos— en información medible. Las estadísticas permiten observar qué materiales se recuperan con mayor frecuencia y los puntos ayudan a mantener la participación de los usuarios.

## 2. Entidades y relaciones

Las entidades principales son `Usuario`, `Material`, `RegistroReciclaje`, `Recompensa` y `Canje`. Un usuario puede realizar muchos registros de reciclaje y muchos canjes. Un material puede aparecer en muchos registros. Una recompensa puede ser canjeada muchas veces mientras tenga stock disponible.

```mermaid
erDiagram
    USUARIO ||--o{ REGISTRO_RECICLAJE : realiza
    MATERIAL ||--o{ REGISTRO_RECICLAJE : corresponde
    USUARIO ||--o{ CANJE : solicita
    RECOMPENSA ||--o{ CANJE : entrega

    USUARIO {
        int UsuarioID PK
        string Nombre
        string Correo UK
        string Telefono
        string Clave
        int PuntosDisponibles
        bool Activo
    }
    MATERIAL {
        int MaterialID PK
        string Nombre
        string Categoria
        int PuntosPorKg
        bool Activo
    }
    REGISTRO_RECICLAJE {
        int RegistroID PK
        int UsuarioID FK
        int MaterialID FK
        decimal CantidadKg
        date FechaRegistro
        int PuntosObtenidos
        string Observaciones
    }
    RECOMPENSA {
        int RecompensaID PK
        string Nombre
        string Descripcion
        int PuntosNecesarios
        int Stock
        bool Activa
    }
    CANJE {
        int CanjeID PK
        int UsuarioID FK
        int RecompensaID FK
        date FechaCanje
        int PuntosUsados
        string Estado
    }
```

## 3. Pseudocódigo del registro de reciclaje

```text
INICIO
    Mostrar formulario de registro
    Leer usuario, material, cantidad, fecha y observaciones

    SI usuario no existe O usuario está inactivo ENTONCES
        Mostrar error de usuario
        TERMINAR
    FIN SI

    SI material no existe O material está inactivo ENTONCES
        Mostrar error de material
        TERMINAR
    FIN SI

    SI cantidad <= 0 ENTONCES
        Mostrar "La cantidad debe ser mayor que cero"
        TERMINAR
    FIN SI

    puntos <- REDONDEAR(cantidad * material.PuntosPorKg)
    Insertar registro con cantidad y puntos
    usuario.PuntosDisponibles <- usuario.PuntosDisponibles + puntos
    Guardar cambios
    Mostrar confirmación con puntos obtenidos
FIN
```

## 4. Pseudocódigo del canje

```text
INICIO
    Leer usuario y recompensa
    Consultar puntos del usuario
    Consultar puntos necesarios y stock de recompensa

    SI usuario no existe O recompensa no existe ENTONCES
        Mostrar error
        TERMINAR
    FIN SI

    SI stock <= 0 ENTONCES
        Mostrar "Recompensa agotada"
        TERMINAR
    FIN SI

    SI puntos del usuario < puntos necesarios ENTONCES
        Mostrar "Puntos insuficientes"
        TERMINAR
    FIN SI

    Crear canje con estado Confirmado
    Restar puntos al usuario
    Reducir stock de la recompensa
    Confirmar transacción
    Mostrar "Canje realizado correctamente"
FIN
```

## 5. POO aplicada

La clase `MaterialReciclable` encapsula la operación `CalcularPuntos`, por lo que la regla de puntos no queda dispersa en la interfaz. La clase `UsuarioReciclaje` encapsula la validación `PuedeCanjear`. Los controladores coordinan las solicitudes y la clase `ReciclajeLogica` concentra el acceso a datos mediante procedimientos almacenados. Esta separación aplica encapsulamiento, responsabilidad única y composición entre objetos.

## 6. Pruebas para la exposición

Primero se inicia sesión con `admin@reciclaje.local` y `123456`. Luego se registra una entrega de 2 kg de Botellas PET. Como el material entrega 10 puntos por kilogramo, el sistema debe calcular 20 puntos. Finalmente se intenta canjear una recompensa de 100 puntos para demostrar la validación de puntos insuficientes. Con más registros se puede demostrar el canje exitoso y la actualización del stock.
