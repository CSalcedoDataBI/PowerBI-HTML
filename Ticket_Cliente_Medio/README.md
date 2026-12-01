# Ticket del cliente medio

El año del cliente medio impreso como un ticket de caja en **HTML Content** para Power BI: lo que gasta en cada categoría a precio de lista, el descuento y el total, con tres notas al margen.

Ficha y vista previa: <https://csalcedodatabi.com/recursos/galeria-html/ticket-cliente-medio>

![Ticket del cliente medio](preview.png)

---

## Abre y pinta

El informe usa **Contoso-Retail** (2023–2024), el modelo maestro de la galería, con los datos de [SampleDataSets](https://github.com/CSalcedoDataBI/SampleDataSets) (MIT) leídos por internet. Descomprimes, abres `pbip/Ticket_Cliente_Medio.pbip` en Power BI Desktop, pulsas **Actualizar** la primera vez y el visual está en la página **«Ticket del cliente medio»**, filtrada al año 2024. La página es un tablero básico: cabecera, segmentador, tres tarjetas, el visual HTML y un gráfico de apoyo.

```
Ticket_Cliente_Medio/
├── pbip/          el informe + su modelo, en texto
├── ticket-cliente-medio.dax      la medida HTML, para copiar
└── Ticket_Cliente_Medio.zip      todo lo anterior
```

## Cómo lo conecto a MIS datos

1. Copia la medida `HTML Average Customer Receipt` de `ticket-cliente-medio.dax`.
2. Cambia la columna de categoría y tus medidas de clientes, ventas a precio de lista, pedidos, unidades, descuento y ventas por cliente.
3. Ponla en un visual **HTML Content** y filtra un año en la página.

## Licencia

MIT — ver [LICENSE](../LICENSE). Hecho por [CSalcedoDataBI](https://csalcedodatabi.com).
