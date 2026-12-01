# Efecto festivos

Una hoja de calendario por cada festivo en **HTML Content** para Power BI: sus ventas frente a un día normal del mismo día de la semana, con la cabecera en verde si vendió más y en rojo si vendió menos.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/efecto-festivos>

![Efecto festivos](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Efecto_Festivos.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en la página **«Efecto festivos»**, filtrada al año 2024. La página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Efecto_Festivos/
├── pbip/          el informe + su modelo, en texto
├── efecto-festivos.dax      la medida HTML, para copiar
└── Efecto_Festivos.zip      todo lo anterior
```

## Cómo lo conecto a MIS datos

1. Copia la medida `HTML Holiday Effect` de `efecto-festivos.dax`.
2. Cambia `[Total Sales]` por tu medida de ventas y las columnas de `DimDate` por las de tu tabla de fechas: la fecha, el nombre del festivo, la marca de festivo (verdadero/falso), el número y el nombre del día de la semana.
3. Ponla en un visual **HTML Content** y filtra un año en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
