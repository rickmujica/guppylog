# GuppyLog

App móvil para acuaristas: registra tus acuarios, cambios de agua y parámetros, recibe recordatorios y consulta un compendio de peces y enfermedades. Hecha con React Native y Expo. Todos los datos se guardan en el teléfono.

## Funciones

- Varios acuarios con nombre, volumen, tipo, fecha de inicio y foto.
- Registro de cambios de agua (porcentaje o litros, acondicionador, notas).
- Registro de parámetros (temperatura, pH, amoníaco, nitritos, nitratos, GH, KH y salinidad en marinos), con aviso cuando un valor sale del rango ideal para el tipo de acuario.
- Recordatorios repetidos con notificaciones locales. Registrar un cambio de agua o un test reinicia el recordatorio correspondiente.
- Compendio: 24 peces comunes de agua dulce y 12 enfermedades con descripción, síntomas, causa, tratamiento y prevención. Agua salada: próximamente.
- Ajustes: modo oscuro, 4 colores de acento, español o inglés, °C/°F, litros/galones, y respaldo para exportar e importar los datos.

## Probar la app

Requisitos: Node 20 o superior y la app **Expo Go** en tu teléfono (App Store o Google Play).

```bash
npm install
npx expo start
```

Escanea el código QR con la cámara (iPhone) o con Expo Go (Android). El teléfono y la computadora deben estar en la misma red Wi‑Fi; si no, usa `npx expo start --tunnel`.

### En simuladores en la nube (iOS y Android)

Un agente puede instalar la app en simuladores de Expo en la nube, recorrer los flujos principales y dejar capturas y un veredicto. Requiere un plan pago de Expo. Ver [docs/QA-EN-LA-NUBE.md](docs/QA-EN-LA-NUBE.md).

## Comandos útiles

```bash
npm run typecheck   # revisa los tipos de TypeScript
npm run lint        # revisa el estilo del código
npx expo-doctor     # revisa la configuración y versiones de Expo
```

## Estructura

```
src/
  app/            pantallas (Expo Router: cada archivo es una ruta)
    (tabs)/       Acuarios, Recordatorios, Compendio, Ajustes
    aquarium/     formulario, detalle, cambio de agua, parámetros, recordatorio
    library/      fichas de peces y enfermedades
  components/     componentes de interfaz reutilizables
  data/           contenido del compendio (peces y enfermedades, en español e inglés)
  lib/            base de datos SQLite, tema, idioma, parámetros, recordatorios
```

## Publicar

Las versiones para tiendas se generan con EAS (`npx eas-cli@latest build`). Antes de publicar faltan el ícono, la pantalla de inicio definitiva y las fotos del compendio.

## Versión web (demo)

La app también corre en el navegador como demo pública (la usa el portafolio). Para generarla: `npx expo export -p web`, que deja el sitio en `dist/`. En Vercel alcanza con importar el repositorio: `vercel.json` ya define el build y la carpeta de salida.

Diferencias con la app del teléfono:

- La primera visita carga dos acuarios de ejemplo (`src/lib/demo.web.ts`) para que haya algo que mirar. Solo pasa una vez por navegador.
- Los ajustes se guardan en `localStorage` (`src/lib/kv.web.ts`), porque la API sincrónica de SQLite en la web necesita `SharedArrayBuffer`, que el navegador no permite dentro de un iframe.
- Las confirmaciones usan los diálogos del navegador (`src/lib/alert.web.ts`) y la copia de seguridad se descarga como archivo.
- No hay notificaciones: los recordatorios se ven en la app pero no avisan.
