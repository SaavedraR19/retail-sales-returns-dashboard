 Retail Sales & Returns Dashboard

Excel → SQL → Power BI

 Overview

Este proyecto presenta un análisis de ventas y devoluciones en un entorno retail, integrando Excel, SQL y Power BI para construir un dashboard interactivo orientado a la toma de decisiones.

El objetivo es proporcionar una visión clara del desempeño del negocio, detectar oportunidades de mejora y analizar el impacto de las devoluciones.

 Data Pipeline

El proyecto sigue un flujo completo de análisis de datos:

Excel: origen del dataset (ventas, productos, clientes, devoluciones)
SQL: limpieza, transformación y cálculo de métricas clave
Power BI: modelado en esquema estrella y visualización
 Data Model

Se diseñó un modelo en esquema estrella, permitiendo un análisis eficiente y escalable.

Fact tables:

Ventas (orders / order_items)
Devoluciones (returns)

Dimension tables:

Productos
Clientes
Tiendas (incluye provincia)
Calendario
 Dashboard Structure
🔹 1. Executive Overview

Vista general del negocio para entender rápidamente el desempeño:

KPIs principales:
Net Sales
Gross Margin %
Orders
AOV (Average Order Value)
Return Rate %
Análisis incluidos:
Evolución de ventas y margen en el tiempo
Ventas por provincia
Ventas por canal
Top productos
🔹 2. Sales & Returns Detail

Análisis detallado para identificar causas y oportunidades:

Devoluciones por motivo
Devoluciones por categoría
Evolución mensual de devoluciones
Matriz de productos con:
Ventas
Unidades
Margen
Tasa de devolución
 Business Value

Este dashboard permite:

Medir el desempeño real del negocio (ventas, volumen y rentabilidad)
Detectar tendencias y cambios en el tiempo
Comparar performance por provincia, categoría y canal
Identificar productos y segmentos con mayor impacto
Analizar devoluciones para reducir pérdidas y mejorar procesos
🛠️ Tools & Technologies
Excel
SQL (PostgreSQL / MySQL)
Power BI
DAX
Data Modeling (Star Schema)
📸 Dashboard Preview

(Acá podés subir las imágenes que me mandaste)

 Repository Structure
project/
│
├── data/              # Dataset original
├── sql/               # Scripts de creación y transformación
├── powerbi/           # Archivo .pbix
├── images/            # Screenshots del dashboard
└── README.md
 Key Insights
Las ventas se concentran en ciertas provincias clave
Existen diferencias de performance entre canales
Algunos productos generan alto volumen pero también alta devolución
Las devoluciones impactan directamente en la rentabilidad
 Contact

Si te interesa el proyecto o querés ver el archivo Power BI (.pbix), no dudes en contactarme.