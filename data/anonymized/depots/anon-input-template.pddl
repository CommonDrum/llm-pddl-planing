(define (problem depotprob0) (:domain depots)
(:objects
  depot0 - type5
  distributor0 - type6
  truck0 truck1 - type9
  pallet0 pallet1 - type14
  crate0 crate1 crate2 crate3 crate4 crate5 crate6 crate7 - type15
  hoist0 hoist1 - type10)
(:init
  (predicate4 pallet0 depot0)
  (predicate2 crate5)
  (predicate4 pallet1 distributor0)
  (predicate2 crate7)
  (predicate4 truck0 distributor0)
  (predicate4 truck1 distributor0)
  (predicate4 hoist0 depot0)
  (predicate1 hoist0)
  (predicate4 hoist1 distributor0)
  (predicate1 hoist1)
  (predicate4 crate0 distributor0)
  (predicate6 crate0 pallet1)
  (predicate4 crate1 distributor0)
  (predicate6 crate1 crate0)
  (predicate4 crate2 depot0)
  (predicate6 crate2 pallet0)
  (predicate4 crate3 distributor0)
  (predicate6 crate3 crate1)
  (predicate4 crate4 depot0)
  (predicate6 crate4 crate2)
  (predicate4 crate5 depot0)
  (predicate6 crate5 crate4)
  (predicate4 crate6 distributor0)
  (predicate6 crate6 crate3)
  (predicate4 crate7 distributor0)
  (predicate6 crate7 crate6)
)

(:goal (and
  <HYPOTHESIS>
))
)
