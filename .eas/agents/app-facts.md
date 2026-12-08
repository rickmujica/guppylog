# GuppyLog: datos para el agente de QA

- Bundle id / package: `com.rickmujica.guppylog` (iOS y Android).
- Los datos viven solo en el teléfono (SQLite). La app arranca vacía en una instalación nueva: no hay datos de ejemplo fuera de la web.
- Idioma: al primer arranque sigue el idioma del dispositivo. Los simuladores suelen estar en inglés, así que la app arranca en **English** salvo que se cambie en Settings/Ajustes.
- Pestañas (ES / EN): Acuarios / Tanks · Recordatorios / Reminders · Compendio / Library · Ajustes / Settings.
- Pantalla inicial vacía: título "Mis acuarios" / "My tanks", texto "Aún no tienes acuarios" / "No tanks yet" y botón "Nuevo acuario" / "New tank".
- Formulario de acuario: Nombre / Name, Volumen / Volume, Tipo / Type (Agua dulce, Plantado, Marino, Salobre / Freshwater, Planted, Marine, Brackish), Fecha de inicio / Start date, Foto / Photo (opcional; no la uses), botón Guardar / Save.
- Detalle del acuario: botones "Cambio de agua" / "Water change", "Parámetros" / "Parameters", "Agregar recordatorio" / "Add reminder".
- Cambio de agua: Fecha, Porcentaje cambiado / Percent changed, Litros / Liters, Acondicionador / Conditioner, Notas.
- Parámetros: Temperatura, pH, Amoníaco / Ammonia, Nitritos / Nitrite, Nitratos / Nitrate, GH, KH. Alcanza con completar uno.
- Recordatorio: Tipo (Cambio de agua, Test de parámetros, Limpiar filtro, Alimentar, Otro), "Repetir cada (días)" / "Repeat every (days)", Primera vez / First time.
- Al guardar el primer recordatorio el sistema pide permiso de notificaciones: acéptalo ("Allow" / "Permitir").
- Ajustes: Modo oscuro / Dark mode (interruptor), Color de acento: Agua, Azul, Coral, Violeta (en inglés pueden mostrarse traducidos), Idioma: "Español" / "English", Unidades °C/°F y L/gal.
- Los campos de fecha abren un selector nativo; deja la fecha por defecto (hoy) salvo que el flujo diga otra cosa.
