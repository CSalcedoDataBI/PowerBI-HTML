# Seguimiento de entregas

Los pedidos enviados como una ruta de reparto en **HTML Content** para Power BI: una parada por día, la parte que llega ese día y cuántos han llegado ya; desde el plazo prometido la ruta se vuelve roja.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/seguimiento-entregas>

![Seguimiento de entregas](demo-es.gif)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Seguimiento_Entregas.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, filtradas al año 2024 y al canal Online: **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés. Cada página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Seguimiento_Entregas/
├── pbip/                          el informe + su modelo, en texto
├── seguimiento-entregas.dax       qué archivo usar
├── html-delivery-tracker-es.dax   la medida HTML completa, en español
├── html-delivery-tracker-en.dax   la misma medida, en inglés
├── demo-es.gif · demo.gif         el visual en movimiento, en español y en inglés
├── social/                        las imágenes de los posts
└── Seguimiento_Entregas.zip       el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia la medida HTML en el idioma que quieras: `html-delivery-tracker-es.dax` o `html-delivery-tracker-en.dax`. Los colores están al principio, en variables, por si quieres cambiarlos.
2. Cambia `'FactSales'[Delivery Days]` por tus días de entrega y `'FactSales'[Late Delivery] = "Yes"` por tu marca de entrega tarde (fija desde qué día va tarde).
3. Ponla en un visual **HTML Content** y filtra un año y el canal de envíos en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
