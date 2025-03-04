```lisp
(define (domain blocks)
  (:requirements :strips)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x)
    (ON ?x ?y)
    (ONTABLE ?x)
  )
  (:action UNSTACK
    :parameters (?x ?y)
    :precondition (and (CLEAR ?x) (ON ?x ?y) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ON ?x ?y)) (CLEAR ?y) (not (HANDEMPTY)))
  )
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (HANDEMPTY) (ONTABLE ?x) (CLEAR ?x))
  )
  (:action PICK-UP
    :parameters (?x)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)))
  )
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (not (HANDEMPTY)) (CLEAR ?y))
    :effect (and (HANDEMPTY) (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)))
  )
)
```