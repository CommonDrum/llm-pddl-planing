```pddl
(define (domain blocks)
  (:requirements :strips)
  (:types block)
  (:predicates
    (ontable ?b - block)
    (clear ?b - block)
    (handempty)
    (holding ?b - block)
    (on ?b1 - block ?b2 - block)
  )

  (:action pickup ; Corresponds to action1
    :parameters (?ob - block)
    :precondition (and
      (handempty)
      (clear ?ob)
      (ontable ?ob)
    )
    :effect (and
      (holding ?ob)
      (not (handempty))
      (not (clear ?ob))
      (not (ontable ?ob))
    )
  )

  (:action putdown ; Corresponds to action2
    :parameters (?ob - block)
    :precondition (and
      (holding ?ob)
    )
    :effect (and
      (handempty)
      (clear ?ob)
      (ontable ?ob)
      (not (holding ?ob))
    )
  )

  (:action stack ; Corresponds to action3
    :parameters (?ob - block ?underob - block)
    :precondition (and
      (holding ?ob)
      (clear ?underob)
    )
    :effect (and
      (handempty)
      (clear ?ob)
      (on ?ob ?underob)
      (not (holding ?ob))
      (not (clear ?underob))
    )
  )

  (:action unstack ; Corresponds to action4
    :parameters (?ob - block ?underob - block)
    :precondition (and
      (handempty)
      (clear ?ob)
      (on ?ob ?underob)
    )
    :effect (and
      (holding ?ob)
      (clear ?underob)
      (not (handempty))
      (not (clear ?ob))
      (not (on ?ob ?underob))
    )
  )
)
```