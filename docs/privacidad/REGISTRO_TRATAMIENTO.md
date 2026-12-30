# Registro de actividades de tratamiento — MealPrep

> **Borrador** (issue #3, ISO/IEC 27701 7.2.8). Es un documento interno, no se publica. Actualízalo cuando cambie un flujo de datos.

**Responsable:** Jhoan Sebastian Rojas · **Última revisión:** 30 de diciembre de 2026

| # | Actividad | Titulares | Datos | Finalidad | Base legal | Sistema / encargado | Ubicación | Retención | Medidas |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Registro e inicio de sesión | Usuarios | Email, hash de contraseña, metadatos de sesión | Autenticación | Autorización | Supabase Auth | EE. UU. (AWS us-east-1) | Cuenta activa; 24 meses de inactividad | TLS, sesión en SecureStore, JWT con expiración |
| 2 | Inicio de sesión con Google | Usuarios | Nombre, email, ID de Google | Autenticación | Autorización | Google, Supabase Auth | EE. UU. / [región] | Igual que la 1 | OAuth con PKCE |
| 3 | Inventario de la nevera | Usuarios | Productos, cantidades, fechas, precios | Gestión del inventario | Autorización | Supabase DB (`fridge_items`) | [región] | Igual que la 1 | RLS por `user_id` |
| 4 | Recetas | Usuarios | Recetas guardadas | Sugerencias | Autorización | Supabase DB (`saved_recipes`) | [región] | Igual que la 1 | RLS por `user_id` |
| 5 | Presupuesto de compras | Usuarios | Sesiones de compra, gastos | Control de gastos | Autorización | Supabase DB (`budget_sessions`, `budget_purchases`) | [región] | Igual que la 1 | RLS por `user_id` |
| 6 | Escaneo de códigos de barras | — | Código de barras (no es dato personal) | Identificar el producto | — | Open Food Facts | Francia | No se guarda | Solo se envía el código |
| 7 | Generar receta con IA | Usuarios | Lista de ingredientes | Sugerencia de receta | Acción del usuario | OpenAI (tercero) | EE. UU. | Según OpenAI | Solo si el usuario pulsa; no incluye identificadores |
| 8 | Alojamiento web | Visitantes | IP, user agent | Servir la app web | Interés legítimo | Netlify | EE. UU. | Según Netlify | HTTPS |
| 9 | Desbloqueo biométrico | Usuarios | Indicador "activado" | Proteger el acceso | Autorización | Dispositivo (SecureStore) | Dispositivo | Hasta desactivarlo | La biometría la gestiona el SO |

## Derechos de los titulares

| Derecho | Cómo se atiende |
|---|---|
| Acceso / portabilidad | *Exportar mis datos* (`accountService.exportMyData`) |
| Supresión | *Eliminar cuenta* (`delete_my_account`, migraciones 006 y 007) |
| Rectificación | Edición desde la app; email para lo demás |
| Consultas y reclamos | jhosebro2108@gmail.com. 10 / 15 días hábiles |

## Pendientes

- [ ] Firmar el DPA de Supabase (Dashboard → Organization → Legal Documents) y guardar la copia.
- [ ] Revisar los términos de tratamiento de datos de Netlify y Google Cloud.
- [ ] Registrar las bases de datos ante el RNBD de la SIC, si aplica (obligatorio para personas jurídicas con activos > 100.000 UVT).
- [ ] Aviso por email antes del borrado por inactividad (issue #4).
