```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (on ?x ?y - block)
    (ontable ?x - block)
    (clear ?x - block)
    (handempty)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (and (ontable ?x) (clear ?x) (handempty))
    :effect (and (not (ontable ?x)) (not (clear ?x)) (not (handempty)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (and (not (handempty)))
    :effect (and (ontable ?x) (clear ?x) (handempty))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (clear ?y) (not (handempty)))
    :effect (and (on ?x ?y) (clear ?x) (handempty) (not (clear ?y)))
  )
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (on ?x ?y) (clear ?x) (handempty))
    :effect (and (not (on ?x ?y)) (clear ?y) (not (handempty)) (not (clear ?x)))
  )
)
```