---- MODULE Contract ----
\* sync: d66122f487413610ae6ff7de0d2dfc29af40e795
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@d66122f
\* anchor accepted: verification/model.k:6@d66122f
\* anchor post: verification/model.k:6@d66122f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5}
Observed == {2,3,4,5}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@d66122f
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
