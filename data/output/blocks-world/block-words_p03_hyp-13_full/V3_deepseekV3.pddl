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
  
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY) (not (CLEAR ?y)))
  )
  
  (:action PICK-UP
    :parameters (?x)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)))
  )
  
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (not (HANDEMPTY))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
  )
)
```