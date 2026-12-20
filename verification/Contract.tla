---- MODULE Contract ----
\* sync: 28dad0f13fc1b0f9ef839fe7c1978d5dd10dc5a2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@28dad0f
\* anchor accepted: verification/model.k:5@28dad0f
\* anchor post: verification/model.k:5@28dad0f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10,11}
Observed == {8,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@28dad0f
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
