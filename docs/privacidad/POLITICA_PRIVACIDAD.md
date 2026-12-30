# Política de tratamiento de datos personales — MealPrep

> **Borrador** (issue #3). Completa los campos `[COMPLETAR]` y haz que lo revise alguien con formación legal antes de publicarlo.
> Marco: Ley 1581 de 2012, Decreto 1377 de 2013 (Colombia) e ISO/IEC 27701.

**Última actualización:** [COMPLETAR fecha]

## 1. Responsable del tratamiento

- Nombre o razón social: [COMPLETAR]
- Identificación (C.C. / NIT): [COMPLETAR]
- Domicilio: [COMPLETAR]
- Correo para temas de privacidad: [COMPLETAR]

## 2. Datos que tratamos

| Dato | Para qué lo usamos |
|---|---|
| Correo electrónico y contraseña (cifrada, la gestiona Supabase Auth) | Crear tu cuenta e iniciar sesión |
| Perfil básico de Google (nombre, correo), si entras con Google | Iniciar sesión |
| Inventario de la nevera (productos, cantidades, fechas, precios) | Mostrar tu inventario y avisarte de vencimientos |
| Recetas guardadas | Sugerirte recetas con lo que tienes |
| Sesiones de compra y gastos | Llevar tu presupuesto de mercado |
| Preferencia de desbloqueo biométrico | Se guarda solo en tu dispositivo. La huella o el rostro **nunca** salen del sistema operativo |

No tratamos datos sensibles (art. 5 Ley 1581) ni datos de menores de forma intencional. No vendemos tus datos ni los usamos para publicidad.

## 3. Base legal y finalidad

Tratamos tus datos con tu **autorización**, que das al crear la cuenta, y solo para prestar el servicio descrito en la tabla anterior.

## 4. Encargados y terceros

| Quién | Qué recibe | Por qué |
|---|---|---|
| Supabase (encargado) | Todos los datos de la cuenta | Base de datos y autenticación |
| Google (encargado) | Datos de inicio de sesión, si usas Google | Inicio de sesión con Google |
| Netlify (encargado) | Datos técnicos de acceso (IP, navegador) | Alojamiento de la versión web |
| Open Food Facts (tercero) | Solo el código de barras que escaneas | Identificar el producto. No se envía ningún dato tuyo |
| OpenAI / ChatGPT (tercero) | Solo la lista de ingredientes, y solo si pulsas "Generar con IA" | Se abre ChatGPT en tu navegador. Desde ese momento aplica la política de OpenAI |

Algunos encargados alojan datos fuera de Colombia (transferencia internacional, art. 26 Ley 1581). [COMPLETAR: región del proyecto Supabase]

## 5. Cuánto tiempo guardamos los datos

- Mientras tengas la cuenta activa.
- **Cuentas inactivas:** se borran automáticamente tras **24 meses** sin actividad (sin inicio de sesión ni uso de la app).
- **Al eliminar tu cuenta** desde la app se borran de inmediato todos tus datos. Pueden quedar en las copias de seguridad de Supabase hasta que estas caduquen ([COMPLETAR: días de retención de backups/PITR]).

## 6. Tus derechos

Puedes conocer, actualizar, rectificar y suprimir tus datos, revocar la autorización, pedir prueba de ella y presentar quejas ante la **Superintendencia de Industria y Comercio (SIC)**.

- **Desde la app:** *Inicio → Exportar mis datos* (copia en JSON) y *Eliminar cuenta*.
- **Por correo:** [COMPLETAR correo]. Respondemos consultas en máximo 10 días hábiles y reclamos en máximo 15 días hábiles (arts. 14 y 15 Ley 1581).

## 7. Seguridad

Conexiones cifradas (HTTPS/TLS), aislamiento por usuario en la base de datos (Row Level Security), sesión guardada en el almacenamiento seguro del dispositivo y desbloqueo biométrico opcional.

## 8. Cambios

Si cambiamos esta política, te avisaremos en la app antes de que el cambio entre en vigor.
