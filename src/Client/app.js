const API_URL = 'http://localhost:8080';

const canvas = document.getElementById('lienzo');
const ctx = canvas.getContext('2d');
const selectCriterio = document.getElementById('criterio');
const btnCalcular = document.getElementById('btn-calcular');
const origen = document.getElementById('origen');
const destino = document.getElementById('destino');
const infoEl = document.getElementById('info');

// Coordenadas esquemáticas de los nodos
const todosLosNodos = {
  a: { x: 295, y: 42 },
  b: { x: 600, y: 52 },
  e: { x: 460, y: 75 },
  c: { x: 150, y: 125 },
  d: { x: 330, y: 120 },
  f: { x: 725, y: 130 },
  g: { x: 190, y: 155 },
  h: { x: 395, y: 155 },
  i: { x: 255, y: 185 },
  j: { x: 460, y: 145 },
  k: { x: 575, y: 130 },
  l: { x: 455, y: 195 },
  m: { x: 535, y: 195 },
  sh: { x: 95, y: 250 },
  o: { x: 335, y: 250 },
  r: { x: 505, y: 245 },
  n: { x: 640, y: 185 },
  s: { x: 695, y: 250 },
  ll: { x: 815, y: 245 },
  q: { x: 130, y: 295 },
  p: { x: 215, y: 295 },
  t: { x: 320, y: 315 },
  u: { x: 575, y: 310 },
  v: { x: 740, y: 300 },
  x: { x: 80, y: 365 },
  y: { x: 175, y: 370 },
  z: { x: 285, y: 355 },
  al: { x: 355, y: 375 },
  be: { x: 515, y: 365 },
  w: { x: 780, y: 345 },
  ch: { x: 455, y: 400 },
  et: { x: 635, y: 385 },
  si: { x: 515, y: 415 },
  rh: { x: 250, y: 445 },
  de: { x: 655, y: 445 }
};

const todosLosTramos = [
  // Tren
  // Primer ciclo
  {origen: 'a', destino: 'b', tipo: 'tren'},
  {origen: 'b', destino: 'n', tipo: 'tren'},
  {origen: 'n', destino: 't', tipo: 'tren'},
  {origen: 't', destino: 'g', tipo: 'tren'},
  {origen: 'g', destino: 'a', tipo: 'tren'},
  // Segundo ciclo
  {origen: 'l', destino: 'v', tipo: 'tren'},
  {origen: 'v', destino: 'ch', tipo: 'tren'},
  {origen: 'ch', destino: 'q', tipo: 'tren'},
  {origen: 'q', destino: 'l', tipo: 'tren'},
  //Bus
  {origen: 'd', destino: 'e', tipo: 'bus'},
  {origen: 'e', destino: 'f', tipo: 'bus'},
  {origen: 'f', destino: 'll', tipo: 'bus'},
  {origen: 'll', destino: 'w', tipo: 'bus'},
  {origen: 'w', destino: 'et', tipo: 'bus'},
  {origen: 'et', destino: 'de', tipo: 'bus'},
  {origen: 'de', destino: 'rh', tipo: 'bus'},
  {origen: 'rh', destino: 'x', tipo: 'bus'},
  {origen: 'x', destino: 'sh', tipo: 'bus'},
  {origen: 'sh', destino: 'c', tipo: 'bus'},
  {origen: 'c', destino: 'd', tipo: 'bus'},
  {origen: 'd', destino: 'o', tipo: 'bus'},
  {origen: 'f', destino: 'm', tipo: 'bus'},
  {origen: 'm', destino: 'o', tipo: 'bus'},
  {origen: 'w', destino: 'u', tipo: 'bus'},
  {origen: 'u', destino: 'o', tipo: 'bus'},
  {origen: 'sh', destino: 'o', tipo: 'bus'},
  {origen: 'rh', destino: 'al', tipo: 'bus'},
  {origen: 'al', destino: 'o', tipo: 'bus'},
  //Caminar
  {origen: 'a', destino: 'd', tipo: 'caminar'},
  {origen: 'a', destino: 'e', tipo: 'caminar'},
  {origen: 'b', destino: 'e', tipo: 'caminar'},
  {origen: 'b', destino: 'f', tipo: 'caminar'},
  {origen: 'k', destino: 'f', tipo: 'caminar'},
  {origen: 'k', destino: 'm', tipo: 'caminar'},
  {origen: 'k', destino: 'j', tipo: 'caminar'},
  {origen: 'j', destino: 'm', tipo: 'caminar'},
  {origen: 'j', destino: 'l', tipo: 'caminar'},
  {origen: 'j', destino: 'e', tipo: 'caminar'},
  {origen: 'j', destino: 'h', tipo: 'caminar'},
  {origen: 'h', destino: 'd', tipo: 'caminar'},
  {origen: 'h', destino: 'o', tipo: 'caminar'},
  {origen: 'i', destino: 'd', tipo: 'caminar'},
  {origen: 'i', destino: 'g', tipo: 'caminar'},
  {origen: 'i', destino: 'sh', tipo: 'caminar'},
  {origen: 'i', destino: 'o', tipo: 'caminar'},
  {origen: 'g', destino: 'c', tipo: 'caminar'},
  {origen: 'n', destino: 'f', tipo: 'caminar'},
  {origen: 'n', destino: 'm', tipo: 'caminar'},
  {origen: 'n', destino: 's', tipo: 'caminar'},
  {origen: 'r', destino: 'm', tipo: 'caminar'},
  {origen: 'r', destino: 'o', tipo: 'caminar'},
  {origen: 'r', destino: 's', tipo: 'caminar'},
  {origen: 'r', destino: 'u', tipo: 'caminar'},
  {origen: 's', destino: 'll', tipo: 'caminar'},
  {origen: 's', destino: 'v', tipo: 'caminar'},
  {origen: 'w', destino: 'v', tipo: 'caminar'},
  {origen: 'u', destino: 'v', tipo: 'caminar'},
  {origen: 'be', destino: 'u', tipo: 'caminar'},
  {origen: 'be', destino: 'al', tipo: 'caminar'},
  {origen: 'be', destino: 'et', tipo: 'caminar'},
  {origen: 'si', destino: 'et', tipo: 'caminar'},
  {origen: 'si', destino: 'de', tipo: 'caminar'},
  {origen: 'si', destino: 'rh', tipo: 'caminar'},
  {origen: 'si', destino: 'ch', tipo: 'caminar'},
  {origen: 'al', destino: 't', tipo: 'caminar'},
  {origen: 'z', destino: 'al', tipo: 'caminar'},
  {origen: 'z', destino: 't', tipo: 'caminar'},
  {origen: 'z', destino: 'p', tipo: 'caminar'},
  {origen: 'z', destino: 'y', tipo: 'caminar'},
  {origen: 'p', destino: 'y', tipo: 'caminar'},
  {origen: 'p', destino: 'o', tipo: 'caminar'},
  {origen: 'p', destino: 'sh', tipo: 'caminar'},
  {origen: 'rh', destino: 'y', tipo: 'caminar'},
  {origen: 'x', destino: 'y', tipo: 'caminar'},
  {origen: 'q', destino: 'y', tipo: 'caminar'},
  {origen: 'q', destino: 'sh', tipo: 'caminar'}
];

async function consultarRuta() {

  const origenVal = origen.value.trim().toLowerCase();
  const destinoVal = destino.value.trim().toLowerCase();
  const criterioVal = selectCriterio.value;
  infoEl.textContent = 'Calculando...';
  dibujarMapa([]);

  if (!origenVal || !destinoVal){
    infoEl.textContent = "Seleccione un origen y un destino.";
    return
  }
  
  if(origen == destino){
    infoEl.textContent = "El origen no puede ser igual al destino.";
    return
  }

  try {
    const params = new URLSearchParams({
      origen: origenVal,
      destino: destinoVal,
      criterio: criterioVal
    });

    const respuesta = await fetch(`${API_URL}/ruta?${params.toString()}`);
    if (!respuesta.ok) {
      throw new Error(`Error HTTP ${respuesta.status}`);
    }

    const datos = await respuesta.json();

    const tramos = datos.tramos || [];
    const textoRuta = tramos
      .map((t) => `${t.desde} → ${t.hasta} (${t.transporte})`)
      .join(" | ");

    const costo = datos.costo_total ?? datos.costo ?? 0;
    const tiempo = datos.tiempo_total ?? datos.tiempo ?? 0;

    infoEl.textContent = `Ruta: ${textoRuta || "Sin tramos"} | Costo: $${costo} | Tiempo: ${tiempo} min`;

    // Extraer secuencia de nodos desde los tramos para dibujarMapa
    const nodosRuta = tramos.reduce((acc, t, idx) => {
      if (idx === 0) acc.push(t.desde);
      acc.push(t.hasta);
      return acc;
    }, []);

    dibujarMapa(nodosRuta);

  } catch (error) {
    console.error('Error al consultar Prolog:', error);
    infoEl.textContent = 'No se pudo conectar con el servidor Prolog.';
    dibujarMapa([]);
  }
}

const coloresPorTipo = {
  tren: "#2563eb",
  caminar: '#6b7280',
  bus: '#e63946'
}

function dibujarMapa(rutaActiva) {
  ctx.clearRect(0, 0, canvas.width, canvas.height);

  todosLosTramos.forEach(({origen, destino, tipo}) => {

    const nodoOrigen = todosLosNodos[origen];
    const nodoDestino = todosLosNodos[destino];

    if(!nodoOrigen || !nodoDestino) return;

    ctx.save();
    ctx.strokeStyle = coloresPorTipo[tipo] || '#cccccc';
    ctx.lineWidth = tipo == 'tren'? 4.5 : 3;
    ctx.setLineDash(tipo == 'caminar'? [6,6] : []);

    ctx.beginPath();
    ctx.moveTo(nodoOrigen.x, nodoOrigen.y);
    ctx.lineTo(nodoDestino.x, nodoDestino.y);
    ctx.stroke();
    ctx.restore();
  });

  // Dibujar rutaActiva encima del mapa base (si es un array de IDs de nodos)
  if (Array.isArray(rutaActiva) && rutaActiva.length > 1) {
  for (let i = 0; i < rutaActiva.length - 1; i++) {
    const idOrigen = rutaActiva[i];
    const idDestino = rutaActiva[i + 1];
    const nodoOrigen = todosLosNodos[idOrigen];
    const nodoDestino = todosLosNodos[idDestino];
    if (!nodoOrigen || !nodoDestino) continue;

    // Buscar el tramo para obtener su 'tipo' (si existe)
    const tramo = todosLosTramos.find(
      (t) =>
        (t.origen === idOrigen && t.destino === idDestino) ||
        (t.origen === idDestino && t.destino === idOrigen)
    );
    const tipo = tramo?.tipo;

    ctx.save();
    // Usa el color por tipo o un color de resaltado (ej. #111827 o #f59e0b)
    ctx.strokeStyle = '#39e646';
    ctx.lineWidth = (tipo === 'tren' ? 4.5 : 3) + 3; // Más gruesa para destacar
    ctx.setLineDash(tipo === 'caminar' ? [6, 6] : []);

    ctx.beginPath();
    ctx.moveTo(nodoOrigen.x, nodoOrigen.y);
    ctx.lineTo(nodoDestino.x, nodoDestino.y);
    ctx.stroke();
    ctx.restore();
  }
}

  // 3. Nodos encima de las líneas
  for (const [nombre, pos] of Object.entries(todosLosNodos)) {
    ctx.fillStyle = '#1d3557';
    ctx.beginPath();
    ctx.arc(pos.x, pos.y, 16, 0, Math.PI * 2);
    ctx.fill();

    ctx.fillStyle = '#ffffff';
    ctx.font = 'bold 14px sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(nombre.toUpperCase(), pos.x, pos.y);
  }
}

// Eventos
btnCalcular.addEventListener('click', consultarRuta);
selectCriterio.addEventListener('change', consultarRuta);


// Carga inicial
consultarRuta();