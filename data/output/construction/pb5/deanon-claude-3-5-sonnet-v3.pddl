(define (domain construction-site)
  (:requirements :strips :typing)

  (:predicates
    (worker ?obj)
    (tool ?obj)
    (welder ?obj)
    (hammer ?obj)
    (drill ?obj)
    (hole1 ?obj)
    (hole2 ?obj)
    (hands-free ?obj)
    (available ?obj)
    (can-use-tool ?obj1 ?obj2)
    (mounted ?obj1 ?obj2 ?obj3)
    (welded-connected ?obj1 ?hole1c ?hole1d ?obj2)
    (holding ?obj1 ?obj2)
    (welded-hole1s ?obj1 ?obj2 ?hole1a ?hole1b)
    (hammered ?obj1 ?obj2 ?obj3)
    (drilled ?obj1 ?obj2 ?obj3)
  )

  (:action pick-up-tool
    :parameters (?obj1 ?obj2)
    :precondition (and
      (worker ?obj1)
      (tool ?obj2)
      (can-use-tool ?obj1 ?obj2)
      (available ?obj2)
    )
    :effect (and
      (holding ?obj1 ?obj2)
    )
  )

  (:action weld-hole1s
    :parameters (?obj1 ?obj2 ?hole1a ?hole1b)
    :precondition (and
      (holding ?obj1 ?obj2)
      (hole1 ?hole1a)
      (hole1 ?hole1b)
    )
    :effect (and
      (welded-hole1s ?obj1 ?obj2 ?hole1a ?hole1b)
    )
  )

  (:action hammer-nail
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (hole2 ?obj3)
      (hammer ?obj2)
    )
    :effect (and
      (hammered ?obj1 ?obj2 ?obj3)
    )
  )

  (:action drill-hole
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (hole2 ?obj3)
      (drill ?obj2)
      (hammered ?obj1 ?obj2 ?obj3)
    )
    :effect (and
      (drilled ?obj1 ?obj2 ?obj3)
    )
  )

  (:action place-welded-hole1s-hole2
    :parameters (?obj1 ?hole1c ?hole1d ?obj2)
    :precondition (and
      (worker ?obj1)
      (hole1 ?hole1c)
      (hole1 ?hole1d)
      (hole2 ?obj2)
      (drilled ?obj1 ?obj2 ?obj2)
    )
    :effect (and
      (mounted ?hole1c ?hole1d ?obj2)
    )
  )
)