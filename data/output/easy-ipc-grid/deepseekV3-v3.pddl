(define (domain grid)
  (:requirements :strips :typing)
  (:types
    place - object
    key - object
    shape - object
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
    :parameters (?p - place ?k - key)
    :precondition (and
                   (at-robot ?p)
                   (at ?k ?p)
                   (not (carrying ?k))
                  )
    :effect (and
              (not (at ?k ?p))
              (carrying ?k)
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