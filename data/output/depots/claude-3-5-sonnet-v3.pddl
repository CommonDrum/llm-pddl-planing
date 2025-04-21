(define (domain depots)
  (:requirements :strips :typing)
  (:types
    place locatable - oobbjj
    depot distributor - place
    truck hoist pallet crate - locatable)

  (:predicates
    (at ?x - locatable ?y - place)
    (on ?x - crate ?y - locatable)
    (in ?x - crate ?y - truck)
    (clear ?x - locatable)
    (available ?x - hoist))

  (:action drive
    :parameters (?t - truck ?from ?to - place)
    :precondition (and
      (at ?t ?from))
    :effect (and
      (not (at ?t ?from))
      (at ?t ?to)))

  (:action lift
    :parameters (?h - hoist ?c - crate ?surf - locatable ?p - place)
    :precondition (and
      (at ?h ?p)
      (available ?h)
      (at ?c ?p)
      (on ?c ?surf)
      (clear ?c))
    :effect (and
      (not (at ?c ?p))
      (not (clear ?c))
      (not (available ?h))
      (not (on ?c ?surf))
      (clear ?surf)))

  (:action drop
    :parameters (?h - hoist ?c - crate ?surf - locatable ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?surf ?p)
      (clear ?surf)
      (not (available ?h)))
    :effect (and
      (available ?h)
      (at ?c ?p)
      (clear ?c)
      (on ?c ?surf)
      (not (clear ?surf))))

  (:action load
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?t ?p)
      (not (available ?h)))
    :effect (and
      (available ?h)
      (in ?c ?t)
      (not (at ?c ?p))))

  (:action unload
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?t ?p)
      (available ?h)
      (in ?c ?t))
    :effect (and
      (not (in ?c ?t))
      (not (available ?h))
      (at ?c ?p))))