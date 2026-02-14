%Commands that I'm going to do so I can copy and paste instead of typing

%Open up the KV store
P = kv:start().

%Add some contacts to the store
kv:set(P, alice, "555-1234").
kv:set(P, bob, "555-5678").

%Get the contacts there were stored in the program charile shows what happens if it aint stored
kv:get(P, alice).
kv:get(P, bob).
kv:get(P, charlie).

%Delete contact
kv:delete(P, alice).

%Check that the contact that got deleted is gone
kv:get(P, alice). 