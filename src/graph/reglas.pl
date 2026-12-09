:- module(reglas, [
    peso_tramo/5
]).

% peso_tramo(Criterio, Transporte, Minutos, Costo, PesoTramo)

% prioridad costo
peso_tramo(costo, _, _, Costo, Costo).

% prioridad tiempo
peso_tramo(tiempo, _, Tiempo, _, Tiempo).