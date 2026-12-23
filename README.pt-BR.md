# Cenários do Dinheiro em Família · ARA 3996

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Cenários do Dinheiro em Família logo">

**Simulador local de cenários de educação financeira em família com comparação lado a lado e gráficos.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Simulador local de cenários de educação financeira em família com comparação lado a lado e gráficos. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Cenários comparam premissas lado a lado; nenhum deles é promessa de retorno.
- A taxa assumida é digitada por você: teste valores cautelosos e otimistas para ver o intervalo.
- O total aportado é seu dinheiro; a parte de crescimento depende totalmente da premissa.
- Taxas e impostos não estão neste cenário, salvo se você os embutir na taxa.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:39960> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Valor inicial** = `600.0`
- **Aporte mensal** = `300.0`
- **Taxa anual assumida (%)** = `7.0`
- **Anos no cenário** = `2`

Saídas:

- **Valor final no cenário**: `8394.19`
- **Total aportado por você**: `7800.0`
- **Crescimento pela taxa assumida**: `594.19`
- **Meses simulados**: `24.0`

```console
$ ./bin/ara3996 demo
Family Money Scenarios
{"agent": "ara3996", "name": "Family Money Scenarios", "inputs": [600.0, 300.0, 7.0, 2], "result": [8394.19, 7800.0, 594.19, 24.0]}
$ ./bin/ara3996 calculate 600.0 300.0 7.0 2 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3996","port":39960}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números financeiros nunca saem desta máquina; exportação e importação são arquivos JSON locais que você controla.

## Limites honestos

Ferramenta educativa de organização apenas: sem recomendação financeira personalizada, sem conectar conta bancária, sem promessa de retorno e sem recomendação de produto, investimento, empréstimo, imposto ou seguro para o seu caso. Cada número é digitado por você, as taxas são premissas que você escolhe e cenários são aritmética, não previsão. Decisões reais pedem sua própria pesquisa e, quando importa, profissional qualificado e fontes oficiais (extratos, contratos, receita, seguradora).

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso financeiro conferido à mão, variante, validação, limites educativos nos três idiomas, exportação/importação locais, página trilíngue, exemplo de acessibilidade - skip link, foco visível, aria-live, movimento reduzido, textos alternativos - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
