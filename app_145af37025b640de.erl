-module(app_145af37025b640de).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    my_supervisor:start_link().

stop(_State) ->
    ok.