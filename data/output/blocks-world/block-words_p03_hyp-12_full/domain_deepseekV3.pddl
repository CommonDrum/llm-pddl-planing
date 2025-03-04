```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ON ?x ?y - block)
    (ONTABLE ?x - block)
  )
  (:action UNSTACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?x) (ON ?x ?y) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ON ?x ?y)) (not (HANDEMPTY)) (CLEAR ?y) (ONTABLE ?x))
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (ONTABLE ?x) (not (HANDEMPTY))
    :effect (and (not (CLEAR ?y)) (not (ONTABLE ?x)) (HANDEMPTY) (ON ?x ?y) (CLEAR ?x))
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)))
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (not (HANDEMPTY))
    :effect (and (HANDEMPTY) (ONTABLE ?x) (CLEAR ?x)))
)
```