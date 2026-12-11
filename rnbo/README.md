# Cycling '74 RNBO WebAssembly Drop-In (`rnbo/`)

> **English** | [Русский](#русский)

Place your exported Max 9 RNBO WebAssembly patch here to run **real Max DSP** directly inside the browser portfolio.

## Steps in Max 9

1. Open your RNBO patcher (`rnbo~`) in **Cycling '74 Max 9**.
2. Open the **Export Sidebar** → choose **Web Export**.
3. Export `patch.export.json` into this folder (`rnbo/patch.export.json`).
4. Reload the site and select **RNBO WASM (Max DSP)** in the `INSPECTOR → AUDIO TRACK` dropdown.
5. `rnbo-loader.js` automatically loads the matching `@rnbo/js` runtime and routes your RNBO output through the portfolio's `subAnalyser`, `fmAnalyser`, and `SCOPE~` oscilloscope.

---

## Русский

Поместите сюда экспортированный из Max 9 патч **RNBO (WebAssembly)**, чтобы запускать **настоящий DSP из Max** прямо на сайте.

### Шаги в Max 9

1. Откройте ваш патч с объектом `rnbo~` в **Cycling '74 Max 9**.
2. Откройте панель экспорта (**Export Sidebar**) → выберите **Web Export**.
3. Сохраните `patch.export.json` в эту папку (`rnbo/patch.export.json`).
4. Обновите страницу и выберите **RNBO WASM (Max DSP)** в списке `INSPECTOR → Мелодия / синтезатор`.
5. Модуль `rnbo-loader.js` автоматически подгрузит нужную версию `@rnbo/js` и подключит выход RNBO к анализаторам `subAnalyser`, `fmAnalyser` и осциллографу `SCOPE~`.
