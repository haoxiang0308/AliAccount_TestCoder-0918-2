-module(counter_app_4d2f1a).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%%===================================================================
%%% Application callbacks
%%%===================================================================

start(_StartType, _StartArgs) ->
    counter_sup_4d2f1a:start_link().

stop(_State) ->
    ok.