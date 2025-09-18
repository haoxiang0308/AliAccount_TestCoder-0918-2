#!/usr/bin/env escript

%% Test script for counter_server_4d2f1a

main(_) ->
    %% Start the Erlang application
    application:start(counter_app_4d2f1a),
    
    %% Test the counter functionality
    io:format("Initial count: ~p~n", [counter_server_4d2f1a:get_count()]),
    
    counter_server_4d2f1a:increment(),
    counter_server_4d2f1a:increment(),
    io:format("After 2 increments: ~p~n", [counter_server_4d2f1a:get_count()]),
    
    counter_server_4d2f1a:decrement(),
    io:format("After 1 decrement: ~p~n", [counter_server_4d2f1a:get_count()]),
    
    counter_server_4d2f1a:reset(),
    io:format("After reset: ~p~n", [counter_server_4d2f1a:get_count()]),
    
    %% Stop the application
    application:stop(counter_app_4d2f1a).