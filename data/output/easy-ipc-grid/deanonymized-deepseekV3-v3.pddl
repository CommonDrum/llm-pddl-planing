Here is the PDDL domain code based on the analysis:

```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    place - object
    shape - object
    key - object
  )
  (:predicates
    (conn ?x ?y - place)
    (at-robot ?x - place)
    (open ?x - place)
    (locked ?x - place)
    (lock-shape ?x - place ?y - shape)
    (at ?x - key ?y - place)
    (key-shape ?x - key ?y - shape)
  )
  (:action unlock
    :parameters (?from ?to - place ?key - key ?shape - shape)
    :precondition (and
      (conn ?from ?to)
      (locked ?to)
      (lock-shape ?to ?shape)
      (at ?key ?from)
      (key-shape ?key ?shape)
    )
    :effect (and
      (not (locked ?to))
      (open ?to)
    )
  )
  (:action move
    :parameters (?from ?to - place)
    :precondition (and
      (conn ?from ?to)
      (open ?to)
    )
    :effect (and
      (not (at-robot ?from))
      (at-robot ?to)
    )
  )
  (:action pickup
    :parameters (?pos - place ?key - key)
    :precondition (and
      (at-robot ?pos)
      (at ?key ?pos)
    )
    :effect (and
      (not (at ?key ?pos))
    )
  )
)
```