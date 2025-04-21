```pddl
(define (domain grid)
  (:requirements :strips :typing)

  (:types
    place key shape - object
  )

  (:predicates
    (at-robot ?p - place)
    (conn ?p1 - place ?p2 - place)
    (open ?p - place)
    (locked ?p - place)
    (lock-shape ?p - place ?s - shape)
    (at ?k - key ?p - place)
    (key-shape ?k - key ?s - shape)
    (holding ?k - key)
    (handsfree)
  )

  (:action move
    :parameters (?from - place ?to - place)
    :precondition (and
      (at-robot ?from)
      (conn ?from ?to)
      (open ?to)
    )
    :effect (and
      (not (at-robot ?from))
      (at-robot ?to)
    )
  )

  (:action pickup
    :parameters (?p - place ?k - key)
    :precondition (and
      (at-robot ?p)
      (at ?k ?p)
      (handsfree)
    )
    :effect (and
      (not (at ?k ?p))
      (not (handsfree))
      (holding ?k)
    )
  )

  (:action drop
      :parameters (?p - place ?k - key)
      :precondition (and
          (at-robot ?p)
          (holding ?k)
      )
      :effect (and
          (not (holding ?k))
          (handsfree)
          (at ?k ?p)
      )
  )

  (:action unlock
    :parameters (?p_from - place ?p_to - place ?k - key ?s - shape)
    :precondition (and
      (at-robot ?p_from)
      (conn ?p_from ?p_to)
      (locked ?p_to)
      (lock-shape ?p_to ?s)
      (holding ?k)
      (key-shape ?k ?s)
    )
    :effect (and
      (not (locked ?p_to))
      (open ?p_to)
      ; Note: Key is not consumed or dropped by the unlock action itself.
      ; If another key needs to be picked up, a separate 'drop' action is required.
    )
  )
)
```