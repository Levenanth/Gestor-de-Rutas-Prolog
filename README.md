# Sistema de Enrutamiento Multimodal (SWI-Prolog + HTML5 Canvas)

Aplicación cliente-servidor para calcular y visualizar rutas óptimas en una red de transporte multimodal. Utiliza **SWI-Prolog** (algoritmo de Dijkstra con criterio dinámico) en el backend y **HTML5 Canvas + JavaScript** en el frontend.

---

## Características

* **Optimización multicriterio:** calcula la ruta óptima según **menor costo** o **menor tiempo** (`dijkstra_criterio/6`).
* **API HTTP en Prolog:** expone `GET /ruta` con `http_dispatch`, `http_parameters`, CORS (`http_cors`) y respuestas JSON (`reply_json_dict/1`).
* **Visualización en `<canvas>`:** renderiza el mapa de estaciones (`a`–`u`, `sh`, `ll`) y traza los tramos del recorrido junto con su costo y tiempo total.

---

## Estructura del Proyecto

```text
Prolog Project/
├── src/
│   ├── Server/
│   │   ├── main.pl        # Servidor HTTP, CORS, tramos_a_dicts/2 y endpoint /ruta
│   │   ├── dijkstra.pl    # Algoritmo de búsqueda de ruta óptima
│   │   ├── graph.pl       # Nodos y conexiones del grafo multimodal
│   │   └── reglas.pl      # Reglas de peso según criterio (costo / tiempo)
│   └── Client/
│       ├── index.html     # Interfaz de selección y <canvas>
│       ├── styles.css     # Estilos de la aplicación
│       └── app.js         # Consultas fetch y renderizado del mapa
└── README.md
```

---

## Ejecución Rápida

### 1. Backend (SWI-Prolog)

Desde `src/Server/`, inicia SWI-Prolog y levanta el servidor en el puerto `8080`:

```bash
swipl main.pl
```

```prolog
?- iniciar_servidor(8080).
```

### 2. Frontend (Navegador)

Abre `src/Client/index.html` en tu navegador, elige el **Criterio**, ingresa **Punto A (Origen)** y **Punto B (Destino)** (por ejemplo, `a` y `b`) y pulsa **Calcular Ruta**.

---

## Endpoint `GET /ruta`

### Parámetros (*Query Params*)

| Parámetro | Tipo | Descripción | Ejemplo |
| :--- | :--- | :--- | :--- |
| `origen` | `atom` | Nodo de salida | `a` |
| `destino` | `atom` | Nodo de llegada | `b` |
| `criterio` | `atom` | `costo` o `tiempo` | `costo` |

### Ejemplo de respuesta (`200 OK`)

```json
{
  "ok": true,
  "origen": "a",
  "destino": "b",
  "criterio": "costo",
  "tiempo_total": 25,
  "costo_total": 12,
  "tramos": [
    {
      "desde": "a",
      "hasta": "d",
      "transporte": "bus",
      "minutos": 10,
      "costo": 5
    }
  ]
}
```