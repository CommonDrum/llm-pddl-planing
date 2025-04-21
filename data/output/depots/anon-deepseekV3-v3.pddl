(define (domain depots)
  (:requirements :strips :typing)
  (:types
    type4 type5 type6 type9 type10 type7 - oobbjj
  )
  (:predicates
    (predicate1 ?x - oobbjj ?y - oobbjj)
    (predicate2 ?x - oobbjj ?y - oobbjj)
    (predicate5 ?x - oobbjj)
    (predicate6 ?x - oobbjj)
  )
  (:action action1
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj)
    :precondition (and (predicate1 ?x ?y))
    :effect (and (not (predicate1 ?x ?y)) (predicate1 ?x ?z))
  )
  (:action action2
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action3
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action4
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action5
    :parameters (?x - oobbjj ?y - oobbjj ?z - oobbjj ?w - oobbjj)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
)
