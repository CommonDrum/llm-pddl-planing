(define (domain depots)
  (:requirements :strips :typing)
  (:types
    depot distributor truck pallet crate hoist - object
  )
  (:predicates
    (at ?x - object ?y - object)
    (on ?x - object ?y - object)
    (available ?x - object)
    (clear ?x - object)
  )
  (:action Drive
    :parameters (?x - object ?y - object ?z - object)
    :precondition (and (at ?x ?y))
    :effect (and (not (at ?x ?y)) (at ?x ?z))
  )
  (:action Lift
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Drop
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Load
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Unload
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
)
