(define (domain blocks)
  (:requirements :strips :typing)
  (:types
    block
  )
  (:predicates
    (on ?x - block)
    (ontable ?x - block)
    (clear ?x ?y - block)
    (handempty)
  )

  (:action pick-up
    :parameters (?x - block)
    :precondition (and
      (ontable ?x)
    )
    :effect (and
      (on ?x)
      (not (ontable ?x))
    )
  )

  (:action put-down
    :parameters (?x - block)
    :precondition (and
      (on ?x)
    )
    :effect (and
      (ontable ?x)
      (not (on ?x))
    )
  )

  (:action stack
    :parameters (?x ?y - block)
    :precondition (and
      (on ?x)
      (not (= ?x ?y))
    )
    :effect (and
      (clear ?x ?y)
      (not (on ?x))
    )
  )

  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and
      (ontable ?x)
      (not (= ?x ?y))
    )
    :effect (and
      (on ?x ?y)
      (not (ontable ?x))
    )
  )
)