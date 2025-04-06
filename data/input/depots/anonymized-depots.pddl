(define (domain depots)
(:requirements :strips :typing)
(:types place locatable - object
	depot distributor - place
        truck hoist surface - locatable
        pallet crate - surface)

(:predicates (at ?var1 - locatable ?var2 - place)
             (predicate1 ?var1 - crate ?var2 - surface)
             (in ?var1 - crate ?var2 - truck)
             (lifting ?var1 - hoist ?var2 - crate)
             (available ?var1 - hoist)
             (predicate2 ?var1 - surface))
	
(:action Drive
  :parameters (?var1 - truck ?var2 - place ?z - place) 
  :precondition (and (at ?var1 ?var2))
  :effect (and (not (at ?var1 ?var2)) (at ?var1 ?z)))

(:action Lift
  :parameters (?var1 - hoist ?var2 - crate ?z - surface ?p - place)
  :precondition (and (at ?var1 ?p) (available ?var1) (at ?var2 ?p) (predicate1 ?var2 ?z) (predicate2 ?var2))
  :effect (and (not (at ?var2 ?p)) (lifting ?var1 ?var2) (not (predicate2 ?var2)) (not (available ?var1)) (predicate2 ?z) (not (predicate1 ?var2 ?z))))

(:action Drop 
  :parameters (?var1 - hoist ?var2 - crate ?z - surface ?p - place)
  :precondition (and (at ?var1 ?p) (at ?z ?p) (predicate2 ?z) (lifting ?var1 ?var2))
  :effect (and (available ?var1) (not (lifting ?var1 ?var2)) (at ?var2 ?p) (not (predicate2 ?z)) (predicate2 ?var2)(predicate1 ?var2 ?z)))

(:action Load
  :parameters (?var1 - hoist ?var2 - crate ?z - truck ?p - place)
  :precondition (and (at ?var1 ?p) (at ?z ?p) (lifting ?var1 ?var2))
  :effect (and (not (lifting ?var1 ?var2)) (in ?var2 ?z) (available ?var1)))

(:action Unload 
  :parameters (?var1 - hoist ?var2 - crate ?z - truck ?p - place)
  :precondition (and (at ?var1 ?p) (at ?z ?p) (available ?var1) (in ?var2 ?z))
  :effect (and (not (in ?var2 ?z)) (not (available ?var1)) (lifting ?var1 ?var2)))
)
