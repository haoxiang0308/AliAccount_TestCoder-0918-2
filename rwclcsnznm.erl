-module(rwclcsnznm).
-behaviour(gen_server).

%% API
-export([
    start_link/0,
    get_state/0,
    set_state/1,
    update_state/1,
    reset_state/0
]).

%% gen_server callbacks
-export([
    init/1,
    handle_call/3,
    handle_cast/2,
    handle_info/2,
    terminate/2,
    code_change/3
]).

-record(state, {
    data = #{} :: map()
}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

get_state() ->
    gen_server:call(?MODULE, get_state).

set_state(NewState) ->
    gen_server:call(?MODULE, {set_state, NewState}).

update_state(UpdateFun) when is_function(UpdateFun, 1) ->
    gen_server:call(?MODULE, {update_state, UpdateFun}).

reset_state() ->
    gen_server:call(?MODULE, reset_state).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_state, _From, State) ->
    {reply, State#state.data, State};

handle_call({set_state, NewState}, _From, _State) ->
    NewState2 = #state{data = NewState},
    {reply, ok, NewState2};

handle_call({update_state, UpdateFun}, _From, State) ->
    UpdatedData = UpdateFun(State#state.data),
    NewState = State#state{data = UpdatedData},
    {reply, ok, NewState};

handle_call(reset_state, _From, _State) ->
    NewState = #state{data = #{}},
    {reply, ok, NewState};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%====================================================================
%% Internal functions
%%====================================================================
