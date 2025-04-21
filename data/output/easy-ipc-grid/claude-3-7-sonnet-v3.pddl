(define (domain grid)
  (:requirements :typing :negative-preconditions)
  
  (:types
    place - oobbjj
    key - oobbjj
    shape - oobbjj
  )
  
  (:predicates
    (at-robot ?p - place)
    (conn ?p1 - place ?p2 - place)
    (at ?k - key ?p - place)
    (holding ?k - key)
    (key-shape ?k - key ?s - shape)
    (lock-shape ?p - place ?s - shape)
    (locked ?p - place)
    (open ?p - place)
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
      (not (exists (?k2 - key) (holding ?k2)))
    )
    :effect (and
      (not (at ?k ?p))
      (holding ?k)
    )
  )
  
  (:action putdown
    :parameters (?p - place ?k - key)
    :precondition (and
      (at-robot ?p)
      (holding ?k)
    )
    :effect (and
      (not (holding ?k))
      (at ?k ?p)
    )
  )
  
  (:action unlock
    :parameters (?p1 - place ?p2 - place ?k - key ?s - shape)
    :precondition (and
      (at-robot ?p1)
      (conn ?p1 ?p2)
      (locked ?p2)
      (lock-shape ?p2 ?s)
      (holding ?k)
      (key-shape ?k ?s)
    )
    :effect (and
      (not (locked ?p2))
      (open ?p2)
    )
  )
)