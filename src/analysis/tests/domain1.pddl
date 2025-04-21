(define (domain variance_test_A)
  (:requirements :strips :typing)
  (:types
    robot item location
  )
  (:predicates
    (at ?x - (either robot item) ?l - location)
    (holding ?r - robot ?i - item)
    (handempty ?r - robot)
    (clear ?i - item)
    (connected ?l1 - location ?l2 - location) ; Symmetric connection assumed
    (dirty ?i - item)
    (on ?i1 - item ?i2 - item)
  )

  ; --- Actions ---

  (:action Move ; Standard move between any two locations
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (at ?r ?from)
    :effect (and
      (at ?r ?to)
      (not (at ?r ?from))
    )
  )

  (:action PICKUP ; Standard pickup
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (and
      (at ?r ?l)
      (at ?i ?l)
      (handempty ?r)
      (clear ?i)
    )
    :effect (and
      (holding ?r ?i)
      (not (at ?i ?l))
      (not (handempty ?r))
      (not (clear ?i))
    )
  )

  (:action Drop ; Standard drop
    :parameters (?r - robot ?i - item ?l - location)
    :precondition (holding ?r ?i)
    :effect (and
      (at ?i ?l)
      (handempty ?r)
      (clear ?i)
      (not (holding ?r ?i))
    )
  )

  (:action Clean ; Clean a specific item
    :parameters (?r - robot ?i - item)
    :precondition (dirty ?i)
    :effect (not (dirty ?i))
  )

  (:action Stack ; Stack item1 on item2
     :parameters (?r - robot ?i1 - item ?i2 - item ?l - location)
     :precondition (and
        (holding ?r ?i1)
        (clear ?i2)
        (at ?r ?l)  ; Robot needs to be at the location
        (at ?i2 ?l) ; Target item needs to be at the location
     )
     :effect (and
        (on ?i1 ?i2)
        (clear ?i1) ; Top item becomes clear
        (handempty ?r)
        (not (holding ?r ?i1))
        (not (clear ?i2)) ; Bottom item no longer clear
     )
  )

)