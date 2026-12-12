:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_cors)).

:- use_module(src/graph/graph).
:- use_module(src/graph/dijkstra).

% Permitir peticiones desde el archivo HTML local (CORS)
:- set_setting(http:cors, [*]).

% Definir el endpoint: http://localhost:8080/ruta
:- http_handler(root(ruta), manejar_ruta, []).

% Iniciar servidor
iniciar_servidor :-
    http_server(http_dispatch, [port(8080)]).

% Manejar la petición HTTP
manejar_ruta(Request) :-
    cors_enable(Request, [methods([get, options])]),
    (   memberchk(method(options), Request)
    ->  format('~n')
    ;   http_parameters(Request, [
            origen(Origen, [atom]),
            destino(Destino, [atom]),
            criterio(Criterio, [atom])
        ]),
        (   dijkstra_criterio(Origen, Destino, Criterio, Tramos, TiempoTotal, CostoTotal)
        ->  tramos_a_dicts(Tramos, TramosDicts),
            reply_json_dict(_{
                ok: true,
                origen: Origen,
                destino: Destino,
                criterio: Criterio,
                tiempo_total: TiempoTotal,
                costo_total: CostoTotal,
                tramos: TramosDicts
            })
        ;   reply_json_dict(_{
                ok: false,
                error: "No se encontro una ruta valida"
            }, [status(404)])
        )
    ).

nodo_a_json(Nombre, _{nombre: Nombre, x: X, y: Y}) :-
    nodo(Nombre, X, Y).

tramos_a_dicts([], []).
tramos_a_dicts([tramo(Desde, Hasta, Transporte, Minutos, Costo) | Resto], [Dict | RestoDicts]) :-
    !,
    Dict = _{
        desde: Desde,
        hasta: Hasta,
        transporte: Transporte,
        minutos: Minutos,
        costo: Costo
    },
    tramos_a_dicts(Resto, RestoDicts).
tramos_a_dicts([Otro | Resto], [Otro | RestoDicts]) :-
    tramos_a_dicts(Resto, RestoDicts).