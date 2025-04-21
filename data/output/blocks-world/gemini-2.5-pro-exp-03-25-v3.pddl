```pddl
(define (domain blocks)
  (:requirements :strips)
  (:types block)
  (:predicates
    (ONTABLE ?b - block)
    (ON ?b1 - block ?b2 - block)
    (CLEAR ?b - block)
    (HANDEMPTY)
    (HOLDING ?b - block)
  )

  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (HOLDING ?x)
                 (NOT (CLEAR ?x))
                 (NOT (ONTABLE ?x))
                 (NOT (HANDEMPTY))
            )
  )

  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (HOLDING ?x)
    :effect (and (ONTABLE ?x)
                 (CLEAR ?x)
                 (HANDEMPTY)
                 (NOT (HOLDING ?x))
            )
  )

  (:action STACK
    :parameters (?x - block ?y - block)
    :precondition (and (HOLDING ?x) (CLEAR ?y))
    :effect (and (ON ?x ?y)
                 (CLEAR ?x)
                 (HANDEMPTY)
                 (NOT (HOLDING ?x))
                 (NOT (CLEAR ?y))
            )
  )

  (:action UNSTACK
    :parameters (?x - block ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (HOLDING ?x)
                 (CLEAR ?y)
                 (NOT (ON ?x ?y))
                 (NOT (CLEAR ?x))
                 (NOT (HANDEMPTY))
            )
  )
)
```