%Declared the module and exported the things needed for this project
-module(kv).
-export([start/0, set/3, get/2, delete/2, loop/1]).

start() ->
    spawn(fun() -> loop(#{} ) end).

%Operator for sending message and sets how the message will be sent
set(Pid, Key, Value) ->
    Pid ! {set, Key, Value}.

%It'll get the key and wait for a bit until it gets the value back
get(Pid, Key) ->
    Pid ! {get, Key, self()},
    receive
        Value -> Value
    end.

%Tell the machine to remove a key
delete(Pid, Key) ->
    Pid ! {delete, Key}.

%Waits looks for the {set, Key, Value} and it'll loop again otherwise it'll ignore and loop again, stays alive forever
loop(State) ->
    receive
        %Stores the key and it creates a map called State along with making a new map with the updated value
        {set, Key, Value} ->
            NewState = maps:put(Key, Value, State),
            loop(NewState);

        %Gets key and if the value in the map is not there
        {get, Key, From} ->
            Value = maps:get(Key, State, not_found),
            From ! Value,
            loop(State);

        %This will remove the message whenever it gets delete message along with removing key and then keeps on running
        {delete, Key} ->
            NewState = maps:remove(Key, State),
            loop(NewState);

        _Other ->
            loop(State)
    end.