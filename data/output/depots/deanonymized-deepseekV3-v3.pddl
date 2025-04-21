```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    depot distributor truck hoist pallet crate
  )
  (:predicates
    (at ?x - pallet ?y - depot)
    (at ?x - truck ?y - distributor)
    (at ?x - crate ?y - distributor)
    (at ?x - hoist ?y - depot)
    (on ?x - crate ?y - pallet)
    (on ?x - crate ?y - crate)
    (available ?x - hoist)
    (clear ?x - crate)
  )
  (:action Drive
    :parameters (?x - truck ?y - distributor ?z - depot)
    :precondition (and)
    :effect (and)
  )
  (:action Lift
    :parameters (?x - hoist ?y - crate ?z - crate ?w - distributor)
    :precondition (and
      (at ?y ?w)
      (on ?y ?z)
      (at ?x ?w)
      (available ?x)
    )
    :effect (and)
  )
  (:action Drop
    :parameters (?x - hoist ?y - crate ?z - pallet ?w - distributor)
    :precondition (and
      (at ?y ?w)
      (on ?y ?z)
      (at ?x ?w)
      (available ?x)
    )
    :effect (and)
  )
  (:action Load
    :parameters (?x - hoist ?y - crate ?z - truck ?w - distributor)
    :precondition (and
      (at ?y ?w)
      (at ?x ?w)
      (available ?x)
    )
    :effect (and)
  )
  (:action Unload
    :parameters (?x - hoist ?y - crate ?z - truck ?w - distributor)
    :precondition (and
      (at ?y ?w)
      (at ?x ?w)
      (available ?x)
    )
    :effect (and)
  )
)
```