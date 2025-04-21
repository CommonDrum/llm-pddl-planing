```pddl
(define (domain domain_name)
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
    :precondition (ontable ?x)
    :effect (clear ?x)
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (clear ?x)
    :effect (ontable ?x)
  )
  (:action stack
    :parameters (?x - block ?y - block)
    :precondition (and (clear ?x) (clear ?y))
    :effect (and (on ?x ?y) (not (clear ?x)))
  )
  (:action unstack
    :parameters (?x - block ?y - block)
    :precondition (and (clear ?x) (clear ?y))
    :effect (and (on ?x ?y) (not (clear ?x)) (not (clear ?y)))
  )
)
```