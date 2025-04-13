(define (domain variance_test_B)
  (:requirements :strips :typing)
  (:types
    robot item location sink ; Added sink type
  )
  (:predicates
    (at ?x - (either robot item) ?l - (either location sink)) ; Allow robot/item at sink too
    (holding ?r - robot ?i - item)
    (handempty ?r - robot)
    (clear ?i - item)
    (connected ?l1 - location ?l2 - location)
    ; (dirty ?i - item) ; Dirty predicate not used in this domain's actions
    (on ?i1 - item ?i2 - item)
    (has_paint ?r - robot) ; New predicates for variation
    (painted ?i - item)
    (robot_clean ?r - robot)
  )

  ; --- Actions ---

  (:action move ; Move requires locations to be connected
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and
        (at ?r ?from)
        (connected ?from ?to) ; Added connectivity requirement
     )
    :effect (and
      (at ?r ?to)
      (not (at ?r ?from))
    )
  )

  (:action pickup ; Pickup doesn't require item to be clear
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and
      (at ?r ?l)
      (at ?i ?l)
      (handempty ?r)
      ; (clear ?i) - Removed precondition
    )
    :effect (and
      (holding ?r ?i)
      (not (at ?i ?l))
      (not (handempty ?r))
      (not (clear ?i)) ; Still makes item not clear
    )
  )

  (:action drop ; Changed significantly: "paints" the item instead of dropping
    :parameters (?r - robot ?i - item) ; Different parameters (no location)
    :precondition (and
        (holding ?r ?i)
        (has_paint ?r) ; Requires robot to have paint
    )
    :effect (and
        (painted ?i) ; Item becomes painted
        (not (has_paint ?r)) ; Robot uses up paint
        ; Note: item remains held, handempty status unchanged - very different effect
    )
  )

  (:action CLEAN ; Robot cleans itself at a sink
    :parameters (?r - robot ?s - sink) ; Different parameters
    :precondition (at ?r ?s) ; Different precondition
    :effect (robot_clean ?r) ; Different effect
  )

  (:action stack ; Identical structure and logic to Stack in domain A
     :parameters (?r - robot ?i1 - item ?i2 - item ?l - location)
     :precondition (and
        (holding ?r ?i1)
        (clear ?i2)
        (at ?r ?l)
        (at ?i2 ?l)
     )
     :effect (and
        (on ?i1 ?i2)
        (clear ?i1)
        (handempty ?r)
        (not (holding ?r ?i1))
        (not (clear ?i2))
     )
  )

)