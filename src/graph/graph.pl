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
conexion(d, e, bus, 10, 2).
conexion(e, f, bus, 14, 2).
conexion(f, ll, bus, 10, 2).
conexion(ll, w, bus, 12, 2).
conexion(w, et, bus, 12, 2).
conexion(et, de, bus, 12, 2).
conexion(de, rh, bus, 10, 2).
conexion(rh, x, bus, 15, 2).
conexion(x, sh, bus, 12, 2).
conexion(sh, c, bus, 15, 2).
conexion(c, d, bus, 16, 2).
conexion(d, o, bus, 14, 2).
conexion(f, m, bus, 12, 2).
conexion(m, o, bus, 14, 2).
conexion(w, u, bus, 10, 2).
conexion(u, o, bus, 12, 2).
conexion(sh, o, bus, 12, 2).
conexion(rh, al, bus, 10, 2).
conexion(al, o, bus, 10, 2).

% --- CAMINAR ---
conexion(a, d, caminar, 8, 0).
conexion(a, e, caminar, 12, 0).
conexion(b, e, caminar, 10, 0).
conexion(b, f, caminar, 14, 0).
conexion(k, f, caminar, 6, 0).
conexion(k, m, caminar, 7, 0).
conexion(k, j, caminar, 8, 0).
conexion(j, m, caminar, 9, 0).
conexion(j, l, caminar, 6, 0).
conexion(j, e, caminar, 6, 0).
conexion(j, h, caminar, 5, 0).
conexion(h, d, caminar, 7, 0).
conexion(h, o, caminar, 7, 0).
conexion(i, d, caminar, 8, 0).
conexion(i, g, caminar, 8, 0).
conexion(i, sh, caminar, 10, 0).
conexion(i, o, caminar, 6, 0).
conexion(g, c, caminar, 8, 0).
conexion(n, f, caminar, 9, 0).
conexion(n, m, caminar, 8, 0).
conexion(n, s, caminar, 10, 0).
conexion(r, m, caminar, 9, 0).
conexion(r, o, caminar, 10, 0).
conexion(r, s, caminar, 11, 0).
conexion(r, u, caminar, 7, 0).
conexion(s, ll, caminar, 8, 0).
conexion(s, v, caminar, 9, 0).
conexion(w, v, caminar, 8, 0).
conexion(u, v, caminar, 7, 0).
conexion(be, u, caminar, 6, 0).
conexion(be, al, caminar, 10, 0).
conexion(be, et, caminar, 8, 0).
conexion(si, et, caminar, 9, 0).
conexion(si, de, caminar, 7, 0).
conexion(si, rh, caminar, 8, 0).
conexion(si, ch, caminar, 7, 0).
conexion(al, t, caminar, 12, 0).
conexion(z, al, caminar, 6, 0).
conexion(z, t, caminar, 7, 0).
conexion(z, p, caminar, 8, 0).
conexion(z, y, caminar, 7, 0).
conexion(p, y, caminar, 8, 0).
conexion(p, o, caminar, 10, 0).
conexion(p, sh, caminar, 9, 0).
conexion(rh, y, caminar, 11, 0).
conexion(x, y, caminar, 11, 0).
conexion(q, y, caminar, 11, 0).
conexion(q, sh, caminar, 11, 0).