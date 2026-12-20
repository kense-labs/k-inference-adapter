---- MODULE Contract ----
\* sync: c0db871be2e573035c559f3e8e0d374b8d30e6d6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@c0db871
\* anchor accepted: verification/model.k:6@c0db871
\* anchor post: verification/model.k:6@c0db871
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@c0db871
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
