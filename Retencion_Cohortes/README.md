# Retención por cohortes

Una tabla de cohortes en **HTML Content** para Power BI: los clientes agrupados por el trimestre de su primera compra y la parte de cada grupo que vuelve a comprar en cada trimestre siguiente, con una fila de media ponderada.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/retencion-cohortes>

![Retención por cohortes](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Retencion_Cohortes.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en la página **«Retención por cohortes»**, sin filtro de año (las cohortes recorren 2023 y 2024). La página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Retencion_Cohortes/
├── pbip/          el informe + su modelo, en texto
├── retencion-cohortes.dax      la medida HTML, para copiar
└── Retencion_Cohortes.zip      todo lo anterior
```

## Cómo lo conecto a MIS datos

1. Copia la medida `HTML Cohort Retention` de `retencion-cohortes.dax`.
2. Cambia `'FactSales'[CustomerKey]` y `'FactSales'[OrderDate]` por la clave de cliente y la fecha de pedido de tu tabla de ventas.
3. Ponla en un visual **HTML Content** sin filtrar el año: la cohorte necesita toda la historia.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
