```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ON ?x ?y - block)
    (ONTABLE ?x - block)
  (:action UNSTACK
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (CLEAR ?y) (not (HANDEMPTY)) (ONTABLE ?x)))
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)) (ONTABLE ?x))
    :effect (and (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)) (HANDEMPTY) (not (ONTABLE ?x))))
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)) (not (ONTABLE ?x)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY) (not (ON ?x ?y)))))
```