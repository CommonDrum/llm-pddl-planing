(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (on ?x - block ?y - block)
    (ontable ?x - block)
    (clear ?x - block)
    (handempty)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (clear ?x)
    :effect (and (ontable ?x) (not (clear ?x)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (ontable ?x)
    :effect (and (clear ?x) (not (ontable ?x)))
  )
  (:action stack
    :parameters (?x - block ?y - block)
    :precondition (and (clear ?x) (ontable ?y))
    :effect (and (on ?x ?y) (not (clear ?x)) (not (ontable ?y)))
  )
  (:action unstack
    :parameters (?x - block ?y - block)
    :precondition (and (on ?x ?y) (clear ?x) (ontable ?y))
    :effect (and (not (on ?x ?y)) (ontable ?x) (clear ?y)))
)
