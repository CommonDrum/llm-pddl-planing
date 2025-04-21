```pddl
(define (domain gridworld-keys)
  (:requirements :strips :typing)

  (:types
    location item lock - object
  )

  (:predicates
    (robot-at ?loc - location)
    (adjacent ?loc1 - location ?loc2 - location)
    (clear ?loc - location)
    (locked ?loc - location)
    (lock-at ?loc - location ?l - lock)
    (item-at ?i - item ?loc - location)
    (key-unlocks ?i - item ?l - lock)
    (holding ?i - item)
    (hand-empty)
  )

  (:action move
    :parameters (?from - location ?to - location)
    :precondition (and
      (robot-at ?from)
      (adjacent ?from ?to)
      (clear ?to)
    )
    :effect (and
      (not (robot-at ?from))
      (robot-at ?to)
    )
  )

  (:action pickup
    :parameters (?loc - location ?i - item)
    :precondition (and
      (robot-at ?loc)
      (item-at ?i ?loc)
      (hand-empty)
    )
    :effect (and
      (not (item-at ?i ?loc))
      (not (hand-empty))
      (holding ?i)
    )
  )

  (:action unlock
    :parameters (?loc - location ?locked_loc - location ?i - item ?l - lock)
    :precondition (and
      (robot-at ?loc)
      (holding ?i)
      (adjacent ?loc ?locked_loc)
      (locked ?locked_loc)
      (lock-at ?locked_loc ?l)
      (key-unlocks ?i ?l)
    )
    :effect (and
      (not (locked ?locked_loc))
      (not (lock-at ?locked_loc ?l))
      (clear ?locked_loc)
      ; Key is not consumed upon unlocking based on traces
    )
  )
)
```