---- MODULE Contract ----
\* sync: e8e494f16859fbf3707bed77aeca69e5d35f69b9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e8e494f
\* anchor accepted: verification/model.k:5@e8e494f
\* anchor post: verification/model.k:5@e8e494f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,12,15,16}
Observed == {10,11,12,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e8e494f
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
