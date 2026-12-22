---- MODULE Contract ----
\* sync: b4d7d80c304be4ab30533a9330f0dfc4d9885743
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b4d7d80
\* anchor accepted: verification/model.k:5@b4d7d80
\* anchor post: verification/model.k:5@b4d7d80
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,17,25}
Observed == {9,17,25}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b4d7d80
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
