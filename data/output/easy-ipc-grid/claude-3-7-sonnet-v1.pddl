(define (domain grid)
  (:requirements :strips)
  (:predicates
    (at-robot ?p - place)
    (at ?k - key ?p - place)
    (holding ?k - key)
    (conn ?p1 - place ?p2 - place)
    (locked ?p - place)
    (open ?p - place)
    (lock-shape ?p - place ?s - shape)
    (key-shape ?k - key ?s - shape)
  )

  (:action move
    :parameters (?from - place ?to - place)
    :precondition (and
                    (at-robot ?from)
                    (conn ?from ?to)
                    (open ?to))
    :effect (and
              (not (at-robot ?from))
              (at-robot ?to))
  )

  (:action pickup
    :parameters (?p - place ?k - key)
    :precondition (and
                    (at-robot ?p)
                    (at ?k ?p))
    :effect (and
              (not (at ?k ?p))
              (holding ?k))
  )

  (:action unlock
    :parameters (?p1 - place ?p2 - place ?k - key ?s - shape)
    :precondition (and
                    (at-robot ?p1)
                    (conn ?p1 ?p2)
                    (locked ?p2)
                    (lock-shape ?p2 ?s)
                    (holding ?k)
                    (key-shape ?k ?s))
    :effect (and
              (not (locked ?p2))
              (open ?p2))
  )
)