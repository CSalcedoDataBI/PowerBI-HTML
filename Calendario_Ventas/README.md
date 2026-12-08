# Calendario de ventas: qué meses y días de la semana venden más

Una cuadrícula mes × día de la semana en **HTML Content** para Power BI: cuanto más oscura la celda, más ventas; la mejor celda va recuadrada y encima de cada mes una barra con su total.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/calendario-ventas>

![Calendario de ventas](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Calendario_Ventas.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, filtradas al año 2024: **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés.

```
Calendario_Ventas/
├── pbip/                                el informe + su modelo, en texto
├── calendario-ventas.dax                qué archivo usar
├── html-calendar-month-weekday-es.dax   la medida HTML completa, en español
├── html-calendar-month-weekday-en.dax   la misma medida, en inglés
├── social/                              las imágenes de los posts
└── Calendario_Ventas.zip                el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia la medida HTML en el idioma que quieras: `html-calendar-month-weekday-es.dax` (escribe en español los meses y los días) o `html-calendar-month-weekday-en.dax` (lee los días de `DayName`). Los colores están al principio, en variables, por si quieres cambiarlos.
2. Cambia tres nombres por los tuyos: el número de mes (`'DimDate'[Month]`, de 1 a 12), el día de la semana (`'DimDate'[DayOfWeek]`, 0 = lunes) y tu medida de ventas (`[Total Sales]`).
3. Ponla en un visual **HTML Content** y filtra un año en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
