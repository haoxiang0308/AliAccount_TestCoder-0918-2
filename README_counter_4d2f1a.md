# Erlang Counter Server

This is a simple gen_server implementation in Erlang that manages a counter state.

## Files

1. `src/counter_server_4d2f1a.erl` - The main gen_server implementation
2. `src/counter_sup_4d2f1a.erl` - Supervisor for the counter server
3. `src/counter_app_4d2f1a.erl` - Application behavior
4. `test_counter_4d2f1a.erl` - Test script

## API

- `start_link()` - Starts the server
- `get_count()` - Returns the current count
- `increment()` - Increments the count by 1
- `decrement()` - Decrements the count by 1
- `reset()` - Resets the count to 0

## Usage

To test the counter server, run:

```bash
escript test_counter_4d2f1a.erl
```

Or in an Erlang shell:

```erlang
1> application:start(counter_app_4d2f1a).
2> counter_server_4d2f1a:get_count().
0
3> counter_server_4d2f1a:increment().
4> counter_server_4d2f1a:get_count().
1
```