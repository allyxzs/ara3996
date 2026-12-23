# Escenarios del Dinero en Familia · ARA 3996

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Escenarios del Dinero en Familia logo">

**Simulador local de escenarios de educación financiera en familia con comparación lado a lado y gráficos.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Simulador local de escenarios de educación financiera en familia con comparación lado a lado y gráficos. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Los escenarios comparan supuestos lado a lado; ninguno es promesa de retorno.
- La tasa supuesta la escribes tú: prueba valores cautelosos y optimistas para ver el rango.
- El total aportado es tu dinero; la parte de crecimiento depende totalmente del supuesto.
- Cargos e impuestos no están en este escenario, salvo que los incluyas en la tasa.

![Captura de la interfaz](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:39960> — EN by default, PT/ES in the selector (preference saved).

## Ejemplo real (demo determinista)

Entradas (see `exemplo/entrada.json`):

- **Valor inicial** = `600.0`
- **Aporte mensual** = `300.0`
- **Tasa anual supuesta (%)** = `7.0`
- **Años en el escenario** = `2`

Salidas:

- **Valor final en el escenario**: `8394.19`
- **Total aportado por ti**: `7800.0`
- **Crecimiento por la tasa supuesta**: `594.19`
- **Meses simulados**: `24.0`

```console
$ ./bin/ara3996 demo
Family Money Scenarios
{"agent": "ara3996", "name": "Family Money Scenarios", "inputs": [600.0, 300.0, 7.0, 2], "result": [8394.19, 7800.0, 594.19, 24.0]}
$ ./bin/ara3996 calculate 600.0 300.0 7.0 2 3
```

![Cifra principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3996","port":39960}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib solo en `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y las specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus números financieros nunca salen de esta máquina; la exportación e importación son archivos JSON locales que tú controlas.

## Límites honestos

Herramienta educativa de organización solamente: sin recomendación financiera personalizada, sin conectar cuenta bancaria, sin promesa de retorno y sin recomendación de producto, inversión, préstamo, impuesto o seguro para tu caso. Cada número lo escribes tú, las tasas son supuestos que eliges y los escenarios son aritmética, no previsión. Las decisiones reales piden tu propia investigación y, cuando importa, un profesional cualificado y fuentes oficiales (extractos, contratos, hacienda, aseguradora).

## Pruebas

`make check` corre `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso financiero verificado a mano, variante, validación, límites educativos en los tres idiomas, exportación/importación locales, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, textos alternativos - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
