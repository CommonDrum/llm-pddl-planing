```lisp
(define (domain blocks)
  (:requirements :strips)
  (:predicates 
    (CLEAR ?x)
    (ONTABLE ?x)
    (ON ?x ?y)
    (HANDEMPTY)
    (HOLDING ?x)
  )
  (:action UNSTACK
    :parameters (?x ?y)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (not (HANDEMPTY)) (CLEAR ?y) (HOLDING ?x))
  )
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (HOLDING ?x) (CLEAR ?y))
    :effect (and (not (HOLDING ?x)) (not (CLEAR ?y)) (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
  )
  (:action PICK-UP
    :parameters (?x)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)) (HOLDING ?x))
  )
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (HOLDING ?x)
    :effect (and (not (HOLDING ?x)) (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
  )
)
```