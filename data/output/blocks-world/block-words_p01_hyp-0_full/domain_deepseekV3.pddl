```lisp
(define (domain blocks)
  (:requirements :strips)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x)
    (ONTABLE ?x)
    (ON ?x ?y)
  (:action UNSTACK
    :parameters (?x ?y)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (CLEAR ?y) (not (HANDEMPTY)) (ONTABLE ?x))
  (:action STACK
    :parameters (?x ?y)
    :precondition (and (CLEAR ?y) (ONTABLE ?x) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)) (HANDEMPTY) (not (ONTABLE ?x)))
  (:action PICK-UP
    :parameters (?x)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  (:action PUT-DOWN
    :parameters (?x)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
```