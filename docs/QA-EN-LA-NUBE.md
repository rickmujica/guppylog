# Probar GuppyLog en simuladores de Expo en la nube

GuppyLog se puede probar en un iPhone y un Android simulados que corren en los servidores de Expo (**Expo Simulators**). No hace falta una Mac ni cuentas de Apple o Google: las builds de simulador no se firman. Un agente (Claude Code u otro) instala la app, la recorre, saca capturas y deja un veredicto `PASS`/`FAIL` por flujo.

## Requisitos

- **Plan pago de Expo.** El plan Free no incluye Expo Simulators. El plan Starter (USD 19 al mes) incluye 60 minutos de simulador al mes hasta 2027; después cuesta USD 0,10 por minuto. Compara planes en https://expo.dev/pricing.
- **Proyecto enlazado a EAS.** Una sola vez: `npx eas-cli@latest init` (agrega `extra.eas.projectId` a `app.json`).
- **Autenticación.** En tu computadora: `npx eas-cli@latest login`. En la nube o en CI: la variable `EXPO_TOKEN` (expo.dev → Account settings → Access tokens).

## Qué hay en el repo

| Archivo | Para qué |
|---|---|
| `eas.json` → perfil `simulator` | Build de simulador iOS (`.app`) y APK de Android, sin firma |
| `.eas/qa-flows/*.md` | Los flujos a probar: crear acuario, cambio de agua, parámetros, recordatorios, ajustes, compendio |
| `.eas/agents/app-facts.md` | Datos de la app que el agente necesita (textos, pantallas, idioma por defecto) |
| `.eas/agents/qa-lane.md` | Cómo debe trabajar el agente en cada flujo y dónde deja el veredicto |
| `scripts/qa-cloud.sh` | Compila o reutiliza la build, abre la sesión, instala, abre la app y la cierra |
| `.claude/skills/eas-simulator` | El skill oficial de Expo (MIT) para que Claude Code sepa usar los simuladores |

## Cómo se usa

```bash
scripts/qa-cloud.sh check          # confirma que tu cuenta tiene acceso
scripts/qa-cloud.sh build ios      # ~15-20 min la primera vez; luego reutiliza si el código nativo no cambió
scripts/qa-cloud.sh start ios      # sesión de máx. 30 min, se cierra sola tras 10 min sin actividad
# … el agente sigue un flujo de .eas/qa-flows/ …
scripts/qa-cloud.sh stop           # siempre al terminar: el tiempo se cobra por minuto
```

Con Claude Code basta con pedir: *"Probá el flujo 02 en iOS con Expo Simulators"*. El skill y los flujos le dan todo lo que necesita. Mientras corre, la sesión tiene un enlace de vista previa privado en expo.dev para mirarla en vivo.

Las capturas y veredictos quedan en `agent-output/` (ignorado por git). La grabación completa de cada sesión queda además en expo.dev.

## Costos de referencia

Un flujo tarda entre 3 y 6 minutos de simulador. Los 6 flujos en una plataforma son unos 25-30 minutos; en ambas, unos 50-60: cerca de los 60 minutos incluidos al mes en Starter.

## Más adelante: QA Swarm

Expo ofrece **QA Swarm**, un workflow de EAS que lanza un agente por flujo y plataforma en paralelo y comenta el resultado en el PR. Los flujos de `.eas/qa-flows/` ya tienen el formato que usa. Para activarlo hace falta además guardar en Expo un token de Claude, y cada corrida consume minutos de simulador y de workflows.
