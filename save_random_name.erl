-module(save_random_name).
-export([save_to_random_file/0]).

save_to_random_file() ->
    % Generate a random filename
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    FileName = "gen_server_" ++ RandomSuffix ++ ".erl",
    
    % Read the content of the state_server.erl file
    {ok, Content} = file:read_file("state_server.erl"),
    
    % Write the content to the new file with random name
    ok = file:write_file(FileName, Content),
    
    io:format("Saved gen_server to file: ~s~n", [FileName]),
    {ok, FileName}.