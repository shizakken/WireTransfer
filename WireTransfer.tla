---------------------------- MODULE WireTransfer ----------------------------
(*
    PlusCal wire transfer spec. This code models two transfers. Both of them
    are single step.
*)
(* See https://thinktla.com/wire-transfer *)
EXTENDS Integers, TLC

(* --algorithm WireTransfer
variables
    balance = [a \in {"alice", "bob"} |-> IF a = "alice" THEN 2 ELSE 0],
    amount = [t \in 1..2 |-> 0],
    ok = [t \in 1..2 |-> FALSE];

(* Properties *)
define
  Accounts == {"alice", "bob"}
  Total == 2
  NoOverdrafts == \A a \in Accounts: balance[a] >= 0
  MoneyConserved == balance["alice"] + balance["bob"] = Total
  EventuallyConserved == <>[](balance["alice"] + balance["bob"] = Total)
  \* Money withdrawn by a transfer that has not deposited yet.
  InFlight == (IF pc[1] = "Deposit" /\ ok[1] THEN amount[1] ELSE 0) + (IF pc[2] = "Deposit" /\ ok[2] THEN amount[2] ELSE 0)
  MoneyConservedWithInFlight == balance["alice"] + balance["bob"] + InFlight = Total
end define;

fair process transfer \in 1..2
begin
  Start:
    with a \in 1..2 do
      amount[self] := a;
    end with;
  CheckAndWithdraw:
    ok[self] := balance["alice"] >= amount[self];
    if ok[self] then
      balance["alice"] := balance["alice"] - amount[self];
    end if;
  Deposit:
    if ok[self] then
      balance["bob"] := balance["bob"] + amount[self];
    end if;
end process;
end algorithm; *)
=============================================================================
