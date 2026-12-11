:- module(dijkstra, [
    dijkstra_criterio/6
]).

:- use_module(graph).
:- use_module(reglas).

% dijkstra_criterio(+Inicio, +Fin, +Criterio, -Tramos, -TiempoTotal, -CostoTotal)
dijkstra_criterio(Inicio, Fin, _Criterio, Tramos, TiempoTotal, CostoTotal) :-
    Inicio == Fin,
    !,
    Tramos = [],
    TiempoTotal = 0,
    CostoTotal = 0.

dijkstra_criterio(Inicio, Fin, Criterio, Tramos, TiempoTotal, CostoTotal) :-
    % Cola: lista de PesoAcumulado-Nodo (ordenada por PesoAcumulado)
    % MejorPeso: dict #{nodo: mejor_peso_acumulado}
    % Padre: dict #{nodo: padre(Anterior, Transporte, Minutos, Costo)}
    put_dict(Inicio, _{}, 0, MejorPesoInicial),
    dijkstra_paso(
        [0-Inicio],
        Fin,
        Criterio,
        MejorPesoInicial,
        _{},
        PadreFinal,
        _PesoFinal
    ),
    reconstruir_tramos(PadreFinal, Inicio, Fin, Tramos, TiempoTotal, CostoTotal).

% Sin camino posible
dijkstra_paso([], _, _, _, _, _, _) :-
    fail.

% El nodo con menor peso acumulado en la cola es el destino: óptimo garantizado
dijkstra_paso([Peso-Fin | _], Fin, _, _, Padre, Padre, Peso) :-
    !.

% Descartar entradas obsoletas en la cola si ya existe un mejor peso registrado
dijkstra_paso([Peso-Nodo | RestoCola], Fin, Criterio, MejorPeso, Padre, PadreFinal, PesoFinal) :-
    get_dict(Nodo, MejorPeso, MejorConocido),
    Peso > MejorConocido,
    !,
    dijkstra_paso(RestoCola, Fin, Criterio, MejorPeso, Padre, PadreFinal, PesoFinal).

% Expandir vecinos directos desde conexion/5 en ambos sentidos
dijkstra_paso([PesoActual-Actual | RestoCola], Fin, Criterio, MejorPeso, Padre, PadreFinal, PesoFinal) :-
    findall(
        tramo_vecino(Vecino, Transporte, Minutos, Costo),
        adyacente(Actual, Vecino, Transporte, Minutos, Costo),
        Vecinos
    ),
    relajar_vecinos(
        Vecinos,
        Actual,
        PesoActual,
        Criterio,
        RestoCola,
        MejorPeso,
        Padre,
        NuevaCola,
        NuevoMejorPeso,
        NuevoPadre
    ),
    keysort(NuevaCola, ColaOrdenada),
    dijkstra_paso(ColaOrdenada, Fin, Criterio, NuevoMejorPeso, NuevoPadre, PadreFinal, PesoFinal).

adyacente(Origen, Destino, Transporte, Minutos, Costo) :-
    conexion(Origen, Destino, Transporte, Minutos, Costo).
adyacente(Origen, Destino, Transporte, Minutos, Costo) :-
    conexion(Destino, Origen, Transporte, Minutos, Costo).

relajar_vecinos([], _, _, _, Cola, MejorPeso, Padre, Cola, MejorPeso, Padre).

relajar_vecinos([tramo_vecino(Vecino, Transporte, Minutos, Costo) | Resto],
                Actual, PesoActual, Criterio, Cola, MejorPeso, Padre,
                ColaFinal, MejorPesoFinal, PadreFinal) :-
    peso_tramo(Criterio, Transporte, Minutos, Costo, PesoTramo),
    NuevoPeso is PesoActual + PesoTramo,
    (   get_dict(Vecino, MejorPeso, MejorAnterior)
    ->  (   NuevoPeso < MejorAnterior
        ->  put_dict(Vecino, MejorPeso, NuevoPeso, MejorTmp),
            put_dict(Vecino, Padre, padre(Actual, Transporte, Minutos, Costo), PadreTmp),
            ColaTmp = [NuevoPeso-Vecino | Cola]
        ;   MejorTmp = MejorPeso,
            PadreTmp = Padre,
            ColaTmp = Cola
        )
    ;   put_dict(Vecino, MejorPeso, NuevoPeso, MejorTmp),
        put_dict(Vecino, Padre, padre(Actual, Transporte, Minutos, Costo), PadreTmp),
        ColaTmp = [NuevoPeso-Vecino | Cola]
    ),
    !,
    relajar_vecinos(Resto, Actual, PesoActual, Criterio, ColaTmp, MejorTmp, PadreTmp,
                    ColaFinal, MejorPesoFinal, PadreFinal).

% Reconstruye tramos en orden y suma minutos y costo reales
reconstruir_tramos(_, Inicio, Inicio, [], 0, 0) :- !.
reconstruir_tramos(Padre, Inicio, Actual, Tramos, TiempoTotal, CostoTotal) :-
    get_dict(Actual, Padre, padre(Anterior, Transporte, Minutos, Costo)),
    reconstruir_tramos(Padre, Inicio, Anterior, TramosPrevios, TiempoPrevio, CostoPrevio),
    append(TramosPrevios, [tramo(Anterior, Actual, Transporte, Minutos, Costo)], Tramos),
    TiempoTotal is TiempoPrevio + Minutos,
    CostoTotal is CostoPrevio + Costo.