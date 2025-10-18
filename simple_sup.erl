-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process
        #{id => simple_worker,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]},
        
        % Example gen_server process
        #{id => simple_server,
          start => {simple_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_server]}
    ],
    
    % Supervisor strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 10},
    
    {ok, {SupFlags, ChildSpecs}}.