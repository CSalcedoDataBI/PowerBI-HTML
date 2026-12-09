# Efecto festivos

Una hoja de calendario por cada festivo en **HTML Content** para Power BI: sus ventas frente a un día normal del mismo día de la semana, con la cabecera en verde si vendió más y en rojo si vendió menos.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/efecto-festivos>

![Efecto festivos](demo-es.gif)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Efecto_Festivos.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, filtradas al año 2024: **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés. Cada página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Efecto_Festivos/
├── pbip/                        el informe + su modelo, en texto
├── efecto-festivos.dax          qué archivo usar, la columna Festivo y la hoja de estilo
├── html-holiday-effect-es.dax   las dos medidas HTML, en español
├── html-holiday-effect-en.dax   las mismas medidas, en inglés
├── demo-es.gif · demo.gif       el visual en movimiento, en español y en inglés
├── social/                      las imágenes de los posts
└── Efecto_Festivos.zip          el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia las dos medidas en el idioma que quieras: de `html-holiday-effect-es.dax`, `HTML Holiday Effect ES` (el visual) y `Holiday Effect Summary ES` (la línea de lectura), que usan la columna `Festivo` de `efecto-festivos.dax`; o de `html-holiday-effect-en.dax`, las mismas en inglés.
2. Cambia `[Total Sales]` por tu medida de ventas y las columnas de `DimDate` por las de tu tabla de fechas: la fecha, el nombre del festivo, la marca de festivo (verdadero/falso), el número y el nombre del día de la semana.
3. En un visual **HTML Content**: la medida en **Values** y tu columna de fecha en **Context** (una hoja por festivo). En Formato, activa **Cross-filtering** y pega la hoja de estilo del final del `.dax` en **Stylesheet**. Pon la medida de resumen como subtítulo (fx) y filtra un año en la página.

Un clic en una hoja filtra el resto de la página por ese día; al pasar el ratón, la hoja dice cuánto se separa de un día normal y su puesto entre los festivos del año.
## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
