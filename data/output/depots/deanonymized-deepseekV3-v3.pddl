(define (domain depots)
  (:requirements :strips :typing)
  (:types
    depot distributor truck pallet crate hoist - oobbjj
  )
  (:predicates
    (at ?x - oobbjj ?y - oobbjj)
    (on ?x - oobbjj ?y - oobbjj)
    (available ?x - oobbjj)
    (clear ?x - oobbjj)
  )
  (:action Drive
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj)
    :precondition (and (at ?x ?y))
    :effect (and (not (at ?x ?y)) (at ?x ?z))
  )
  (:action Lift
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Drop
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Load
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
  (:action Unload
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (at ?x ?w) (on ?x ?y))
    :effect (and (not (at ?x ?w)) (not (on ?x ?y)) (at ?x ?z) (on ?x ?z))
  )
)
