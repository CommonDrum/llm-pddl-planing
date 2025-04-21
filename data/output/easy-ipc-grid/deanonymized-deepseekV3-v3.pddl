(define (domain grid)
  (:requirements :strips :typing)
  (:types
    place - oobbjj
    shape - oobbjj
    key - oobbjj
  )
  (:predicates
    (conn ?x ?y - place)
    (at ?k - key ?p - place)
    (at-robot ?p - place)
    (locked ?p - place)
    (open ?p - place)
    (lock-shape ?p - place ?k - shape)
    (key-shape ?k - key ?s - shape)
    (has-key ?k - key)
  )
  (:action unlock
    :parameters (?from ?to - place ?key - key ?shape - shape)
    :precondition (and 
                    (conn ?from ?to)
                    (locked ?to)
                    (lock-shape ?to ?shape)
                    (key-shape ?key ?shape)
                    (at ?key ?from)
                    (at-robot ?from)
                  )
  )
    :effect (and 
              (not (at-robot ?from))
              (at-robot ?to)
              (not (locked ?to))
  )
  (:action move
    :parameters (?from ?to - place)
    :precondition (and 
                    (conn ?from ?to)
                    (open ?to)
                    (at-robot ?from)
                  )
    :effect (and 
              (not (at-robot ?from))
              (at-robot ?to))
  )
  (:action pickup
    :parameters (?pos - place ?key - key)
    :precondition (and 
                    (at-robot ?pos)
                    (at ?key ?pos)
                  )
    :effect (and 
              (has-key ?key))
  )
)
