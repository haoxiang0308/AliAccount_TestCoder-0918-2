-module(counter_sup_4d2f1a).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

%%%===================================================================
%%% API functions
%%%===================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

init([]) ->
    Counter = {counter_server_4d2f1a,
               {counter_server_4d2f1a, start_link, []},
               permanent, 5000, worker, [counter_server_4d2f1a]},
    
    {ok, {{one_for_one, 5, 10}, [Counter]}}.