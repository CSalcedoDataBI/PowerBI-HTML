# Ticket del cliente medio

El año del cliente medio impreso como un ticket de caja en **HTML Content** para Power BI: lo que gasta en cada categoría a precio de lista, el descuento y el total, con tres notas al margen.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/ticket-cliente-medio>

![Ticket del cliente medio](demo-es.gif)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Ticket_Cliente_Medio.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en dos páginas, filtradas al año 2024: **«Español»**, con las etiquetas y los números en español, y **«English»**, el mismo visual en inglés. Cada página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Ticket_Cliente_Medio/
├── pbip/                                  el informe + su modelo, en texto
├── ticket-cliente-medio.dax               qué archivo usar y la columna Categoria
├── html-average-customer-receipt-es.dax   la medida HTML completa, en español
├── html-average-customer-receipt-en.dax   la misma medida, en inglés
├── demo-es.gif · demo.gif                 el visual en movimiento, en español y en inglés
├── social/                                las imágenes de los posts
└── Ticket_Cliente_Medio.zip               el PBIP y las medidas
```

## Cómo lo conecto a MIS datos

1. Copia la medida HTML en el idioma que quieras: `html-average-customer-receipt-es.dax` o `html-average-customer-receipt-en.dax`. Los colores están al principio, en variables, por si quieres cambiarlos.
2. Cambia la columna de categoría (`'DimProduct'[Categoria]` en español, `'DimProduct'[CategoryName]` en inglés) y tus medidas de clientes, ventas a precio de lista, pedidos, unidades, descuento y ventas por cliente.
3. Ponla en un visual **HTML Content** y filtra un año en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
