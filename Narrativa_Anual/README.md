# Narrativa del año

El año contado en tres frases, en **HTML Content** para Power BI: cuánto crecieron las ventas, qué marca lideró, qué categoría creció más y cuál menos, y el margen. Se escribe solo desde el modelo y cambia con el filtro de año.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/narrativa-anual>

![Narrativa del año](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Narrativa_Anual.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, filtradas al año 2024: **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés.

```
Narrativa_Anual/
├── pbip/                           el informe + su modelo, en texto
├── narrativa-anual.dax             qué archivo usar y la columna Categoria
├── html-insight-narrative-es.dax   la medida HTML completa, en español
├── html-insight-narrative-en.dax   la misma medida, en inglés
├── social/                         las imágenes de los posts
└── Narrativa_Anual.zip             el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia la medida HTML en el idioma que quieras: `html-insight-narrative-es.dax` o `html-insight-narrative-en.dax`. Los colores están al principio, en variables, por si quieres cambiarlos.
2. Cambia `[Total Sales]`, `[Sales PY]` y `[Margin %]` por tus medidas, y `'DimProduct'[Brand]` por tu columna de marca. La categoría sale de `'DimProduct'[CategoryName]` en inglés y de la columna calculada `'DimProduct'[Categoria]` en español (está en `narrativa-anual.dax`: cambia los nombres por los de tus categorías).
3. Ponla en un visual **HTML Content** y filtra un año en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
