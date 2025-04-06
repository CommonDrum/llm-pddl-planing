```pddl
(define (domain grid)
  (:requirements :strips :typing)
  (:types
    place
    key
    shape
  )
  (:predicates
    (at-robot ?p - place)
    (conn ?from - place ?to - place)
    (open ?p - place)
    (locked ?p - place)
    (lock-shape ?p - place ?s - shape)
    (at ?k - key ?p - place)
    (key-shape ?k - key ?s - shape)
    (carrying ?k - key)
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
    :parameters (?k - key ?p - place)
    :precondition (and
      (at-robot ?p)
      (at ?k ?p)
      (not (carrying ?k))
    :effect (and
      (carrying ?k)
      (not (at ?k ?p))
    )
  )
  (:action unlock
    :parameters (?from - place ?to - place ?k - key ?s - shape)
    :precondition (and
      (at-robot ?from)
      (conn ?from ?to)
      (locked ?to)
      (lock-shape ?to ?s)
      (carrying ?k)
      (key-shape ?k ?s)
    )
    :effect (and
      (open ?to)
      (not (locked ?to))
    )
  )
)
```