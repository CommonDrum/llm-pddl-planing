```lisp
(define (domain blocks)
  (:requirements :strips)
  (:predicates
    (HANDEMPTY)
    (CLEAR ?x)
    (ONTABLE ?x)
    (ON ?x ?y)
  )
  (:action UNSTACK
    :parameters (?x ?y)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (CLEAR ?y) (not (HANDEMPTY)))
  )
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)) (HANDEMPTY))
  )
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
  )
)
```