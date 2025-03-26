(define (problem depotprob0) (:domain depots)
(:objects
  depot0 - type5
  distributor0 - type6
  truck0 truck1 - type9
  pallet0 pallet1 - type14
  crate0 crate1 crate2 crate3 crate4 crate5 crate6 crate7 - type15
  hoist0 hoist1 - type10)
(:init
  (predicate3 pallet0 depot0)
  (predicate5 crate5)
  (predicate3 pallet1 distributor0)
  (predicate5 crate7)
  (predicate3 truck0 distributor0)
  (predicate3 truck1 distributor0)
  (predicate3 hoist0 depot0)
  (predicate2 hoist0)
  (predicate3 hoist1 distributor0)
  (predicate2 hoist1)
  (predicate3 crate0 distributor0)
  (predicate4 crate0 pallet1)
  (predicate3 crate1 distributor0)
  (predicate4 crate1 crate0)
  (predicate3 crate2 depot0)
  (predicate4 crate2 pallet0)
  (predicate3 crate3 distributor0)
  (predicate4 crate3 crate1)
  (predicate3 crate4 depot0)
  (predicate4 crate4 crate2)
  (predicate3 crate5 depot0)
  (predicate4 crate5 crate4)
  (predicate3 crate6 distributor0)
  (predicate4 crate6 crate3)
  (predicate3 crate7 distributor0)
  (predicate4 crate7 crate6)
)

(:goal (and
  <HYPOTHESIS>
))
)
