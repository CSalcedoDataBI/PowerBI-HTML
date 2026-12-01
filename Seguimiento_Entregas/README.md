# Seguimiento de entregas

Los pedidos enviados como una ruta de reparto en **HTML Content** para Power BI: una parada por día, la parte que llega ese día y cuántos han llegado ya; desde el plazo prometido la ruta se vuelve roja.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/seguimiento-entregas>

![Seguimiento de entregas](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Seguimiento_Entregas.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en la página **«Seguimiento de entregas»**, filtrada al año 2024 y al canal Online. La página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Seguimiento_Entregas/
├── pbip/          el informe + su modelo, en texto
├── seguimiento-entregas.dax      la medida HTML, para copiar
└── Seguimiento_Entregas.zip      todo lo anterior
```

## Cómo lo conecto a MIS datos

1. Copia la medida `HTML Delivery Tracker` de `seguimiento-entregas.dax`.
2. Cambia `'FactSales'[Delivery Days]` por tus días de entrega y `'FactSales'[Late Delivery] = "Yes"` por tu marca de entrega tarde (fija desde qué día va tarde).
3. Ponla en un visual **HTML Content** y filtra un año y el canal de envíos en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
