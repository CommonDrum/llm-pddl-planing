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
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (CLEAR ?y) (not (HANDEMPTY)))
  )
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY) (not (CLEAR ?y)))
  )
  (:action PICK-UP
    :parameters (?x)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
  )
)
```