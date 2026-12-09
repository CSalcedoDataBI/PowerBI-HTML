# Retención por cohortes

Una tabla de cohortes en **HTML Content** para Power BI: los clientes agrupados por el trimestre de su primera compra y la parte de cada grupo que vuelve a comprar en cada trimestre siguiente, con una fila de media ponderada.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/retencion-cohortes>

![Retención por cohortes](demo-es.gif)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Retencion_Cohortes.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, sin filtro de año (las cohortes recorren 2023 y 2024): **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés. Cada página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Retencion_Cohortes/
├── pbip/                          el informe + su modelo, en texto
├── retencion-cohortes.dax         qué archivo usar y la hoja de estilo
├── html-cohort-retention-es.dax   las dos medidas HTML, en español
├── html-cohort-retention-en.dax   las mismas medidas, en inglés
├── demo-es.gif · demo.gif         el visual en movimiento, en español y en inglés
├── social/                        las imágenes de los posts
└── Retencion_Cohortes.zip         el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia las dos medidas en el idioma que quieras: de `html-cohort-retention-es.dax`, `HTML Cohort Retention ES` (el visual) y `Cohort Retention Summary ES` (la línea de lectura); o de `html-cohort-retention-en.dax`, las mismas en inglés.
2. Cambia `'FactSales'[CustomerKey]` y `'FactSales'[OrderDate]` por la clave de cliente y la fecha de pedido de tu tabla de ventas, y `'DimDate'[YearQuarter]` por el trimestre de tu tabla de fechas.
3. En un visual **HTML Content**: la medida en **Values** y el trimestre en **Context** (una fila por cohorte). En Formato, activa **Cross-filtering** y pega la hoja de estilo del final del `.dax` en **Stylesheet**. Pon la medida de resumen como subtítulo (fx) y no filtres el año: la cohorte necesita toda la historia.

Un clic en una cohorte filtra el resto de la página por su trimestre; al pasar el ratón por una celda, dice cuántos puntos se separa de la media de todos los grupos.
## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
