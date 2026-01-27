-module(my_gen_server).
-behaviour(gen_server).

-export([start_link/0, init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

-record(state, {counter = 0}).

%% API
start_link() ->
    gen_server:start_link({local, ?SERVER}, ?MODULE, [], []).

%% gen_server callbacks
init([]) ->
    {ok, #state{}}.

handle_call(get_counter, _From, State) ->
    {reply, State#state.counter, State};

handle_call({increment_counter, Value}, _From, State) when is_integer(Value), Value >= 0 ->
    NewCounter = State#state.counter + Value,
    {reply, ok, State#state{counter = NewCounter}};

handle_call(Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(increment_counter, State) ->
    {noreply, State#state{counter = State#state.counter + 1}};

handle_cast(Request, State) ->
    {noreply, State}.

handle_info({'EXIT', _Pid, normal}, State) ->
    {noreply, State};

handle_info(Info, State) ->
    io:format("Received info: ~p~n", [Info]),
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.