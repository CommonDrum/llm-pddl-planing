(define (domain depots)
  (:requirements :strips :typing)
  (:types
    place locatable - object
    depot distributor - place
    truck hoist pallet crate - locatable)
  
  (:predicates
    (at ?x - locatable ?y - place)
    (on ?x - crate ?y - locatable)
    (in ?x - crate ?y - truck)
    (clear ?x - locatable)
    (available ?x - hoist))
  
  (:action lift
    :parameters (?h - hoist ?c - crate ?s - locatable ?p - place)
    :precondition (and
      (at ?h ?p)
      (available ?h)
      (at ?c ?p)
      (on ?c ?s)
      (clear ?c))
    :effect (and
      (not (on ?c ?s))
      (not (clear ?c))
      (not (available ?h))
      (clear ?s)
      (holding ?h ?c)))
  
  (:action drop
    :parameters (?h - hoist ?c - crate ?s - locatable ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?s ?p)
      (clear ?s)
      (holding ?h ?c))
    :effect (and
      (available ?h)
      (not (holding ?h ?c))
      (at ?c ?p)
      (on ?c ?s)
      (clear ?c)
      (not (clear ?s))))
  
  (:action load
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?t ?p)
      (holding ?h ?c))
    :effect (and
      (not (holding ?h ?c))
      (in ?c ?t)
      (available ?h)))
  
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
      (holding ?h ?c)))
  
  (:action drive
    :parameters (?t - truck ?from - place ?to - place)
    :precondition (and
      (at ?t ?from))
    :effect (and
      (not (at ?t ?from))
      (at ?t ?to)))
  
  (:action holding
    :parameters (?h - hoist ?c - crate))
)