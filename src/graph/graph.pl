:- module(graph, [
    nodo/3,
    conexion/5
]).

% nodos(Nombre, coordenadaX, coordenadaY)

nodo(a, 295, 42).
nodo(b, 600, 52).
nodo(e, 460, 75).
nodo(c, 150, 125).
nodo(d, 330, 120).
nodo(f, 725, 130).
nodo(g, 190, 155).
nodo(h, 395, 155).
nodo(i, 255, 185).
nodo(j, 460, 145).
nodo(k, 575, 130).
nodo(l, 455, 195).
nodo(m, 535, 195).
nodo(sh, 95, 250).
nodo(o, 335, 250).
nodo(r, 505, 245).
nodo(n, 640, 185).
nodo(s, 695, 250).
nodo(ll, 815, 245).
nodo(q, 130, 295).
nodo(p, 215, 295).
nodo(t, 320, 315).
nodo(u, 575, 310).
nodo(v, 740, 300).
nodo(x, 80, 365).
nodo(y, 175, 370).
nodo(z, 285, 355).
nodo(al, 355, 375).
nodo(be, 515, 365).
nodo(w, 780, 345).
nodo(ch, 455, 400).
nodo(et, 635, 385).
nodo(si, 515, 415).
nodo(rh, 250, 445).
nodo(de, 655, 44).



% conexion(PuntoA, PuntoB, Transporte, Minutos, Costo)

% --- TREN ---
conexion(a, b, tren, 8, 5).
conexion(b, n, tren, 10, 5).
conexion(n, t, tren, 12, 5).
conexion(t, g, tren, 10, 5).
conexion(g, a, tren, 15, 5).
conexion(l, v, tren, 12, 5).
conexion(v, ch, tren, 14, 5).
conexion(ch, q, tren, 12, 5).
conexion(q, l, tren, 14, 5).

% --- BUS ---
conexion(d, e, bus, 10, 3).
conexion(e, f, bus, 14, 3).
conexion(f, ll, bus, 10, 3).
conexion(ll, w, bus, 12, 3).
conexion(w, et, bus, 12, 3).
conexion(et, de, bus, 12, 3).
conexion(de, rh, bus, 10, 3).
conexion(rh, x, bus, 15, 3).
conexion(x, sh, bus, 12, 3).
conexion(sh, c, bus, 15, 3).
conexion(c, d, bus, 16, 3).
conexion(d, o, bus, 14, 3).
conexion(f, m, bus, 12, 3).
conexion(m, o, bus, 14, 3).
conexion(w, u, bus, 10, 3).
conexion(u, o, bus, 12, 3).
conexion(sh, o, bus, 12, 3).
conexion(rh, al, bus, 10, 3).
conexion(al, o, bus, 10, 3).

% --- bicicleta ---
conexion(a, d, bicicleta, 8, 2).
conexion(a, e, bicicleta, 12, 2).
conexion(b, e, bicicleta, 10, 2).
conexion(b, f, bicicleta, 14, 2).
conexion(k, f, bicicleta, 6, 2).
conexion(k, m, bicicleta, 7, 2).
conexion(k, j, bicicleta, 8, 2).
conexion(j, m, bicicleta, 9, 2).
conexion(j, l, bicicleta, 6, 2).
conexion(j, e, bicicleta, 6, 2).
conexion(j, h, bicicleta, 5, 2).
conexion(h, d, bicicleta, 7, 2).
conexion(h, o, bicicleta, 7, 2).
conexion(i, d, bicicleta, 8, 2).
conexion(i, g, bicicleta, 8, 2).
conexion(i, sh, bicicleta, 10, 2).
conexion(i, o, bicicleta, 6, 2).
conexion(g, c, bicicleta, 8, 2).
conexion(n, f, bicicleta, 9, 2).
conexion(n, m, bicicleta, 8, 2).
conexion(n, s, bicicleta, 10, 2).
conexion(r, m, bicicleta, 9, 2).
conexion(r, o, bicicleta, 10, 2).
conexion(r, s, bicicleta, 11, 2).
conexion(r, u, bicicleta, 7, 2).
conexion(s, ll, bicicleta, 8, 2).
conexion(s, v, bicicleta, 9, 2).
conexion(w, v, bicicleta, 8, 2).
conexion(u, v, bicicleta, 7, 2).
conexion(be, u, bicicleta, 6, 2).
conexion(be, al, bicicleta, 10, 2).
conexion(be, et, bicicleta, 8, 2).
conexion(si, et, bicicleta, 9, 2).
conexion(si, de, bicicleta, 7, 2).
conexion(si, rh, bicicleta, 8, 2).
conexion(si, ch, bicicleta, 7, 2).
conexion(al, t, bicicleta, 12, 2).
conexion(z, al, bicicleta, 6, 2).
conexion(z, t, bicicleta, 7, 2).
conexion(z, p, bicicleta, 8, 2).
conexion(z, y, bicicleta, 7, 2).
conexion(p, y, bicicleta, 8, 2).
conexion(p, o, bicicleta, 10, 2).
conexion(p, sh, bicicleta, 9, 2).
conexion(rh, y, bicicleta, 11, 2).
conexion(x, y, bicicleta, 11, 2).
conexion(q, y, bicicleta, 11, 2).
conexion(q, sh, bicicleta, 11, 2).